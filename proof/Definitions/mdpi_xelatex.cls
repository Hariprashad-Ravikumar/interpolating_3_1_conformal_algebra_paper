%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%	MDPI class for XeLaTeX version
%% %%	For any information please send an e-mail to:
%% %%		latex@mdpi.com
%% %%
%% %%	Initial class provided by:
%% %%		Stefano Mariani 
%% %%     Modified by:
%% %%		Dietrich Rordorf 
%% %%		Peter Harremoes 
%% %%		Zeno Schumacher 
%% %%		Maddalena Giulini 
%% %%		Andres Gartmann 
%% %%		Dr. Janine Daum 
%% %%		Xiu Li
%% %%     Versions:
%% %%		v1.0 before Dr. Janine Daum
%% %%		v2.0 when Dr. Janine Daum started (March 2013)
%% %%		v3.0 layout change September 2015
%%%%		v4.0 layout change December 2020
%%%%           v5.0 layout change December 2024
%%%%           v6.0 layout change December 2025
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% IDENTIFICATION
\def\mdpidate{2026-11-09}
\def\mdpiversion{v6.5e-xelatex}
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{Definitions/mdpi}[\mdpidate\ \mdpiversion\ MDPI paper class for xelatex]

 %% PRELIMINARY DECLARATIONS
\LoadClass[10pt,a4paper]{article}
\RequirePackage[T1]{fontenc}
\RequirePackage[utf8]{inputenc}
\RequirePackage{calc}
\RequirePackage{indentfirst}
\RequirePackage{fancyhdr}
\RequirePackage{graphicx}
\RequirePackage{lastpage}
\RequirePackage{ifthen}
\RequirePackage{float}
\RequirePackage{amsmath}
\RequirePackage{amssymb} % For math environment bold format
\RequirePackage[right,mathlines]{lineno}
\RequirePackage{setspace}
\RequirePackage{enumitem}
\RequirePackage{mathpazo}
\RequirePackage{booktabs} % For \toprule etc. in tables
\RequirePackage{titlesec}
\RequirePackage{etoolbox} % For \AtBeginDocument etc.
\RequirePackage{tabto} % To use tab for alignment on first page
\RequirePackage{xcolor, colortbl} % To provide color for soul (for english editing), for adding cell color of table
\RequirePackage{soul} % To highlight text
\newcommand{\highlighting}[1]{\colorbox{yellow}{#1}}
\newcommand{\highlighted}[2][yellow]{\mathchoice%
  {\colorbox{#1}{$\displaystyle#2$}}%
  {\colorbox{#1}{$\textstyle#2$}}%
  {\colorbox{#1}{$\scriptstyle#2$}}%
  {\colorbox{#1}{$\scriptscriptstyle#2$}}}%
\RequirePackage{multirow}
\RequirePackage{microtype} % For command \textls[]{}
\RequirePackage{tikz} % For \foreach used for Orcid icon
\RequirePackage{refcount} % To enable extracting the value of the counter "LastPage" 
\RequirePackage{changepage} % To adjust the width of the column for the title part and figures/tables (adjustwidth environment)
\RequirePackage{attrib} % For XML2PDF use \tag{} for equation
\RequirePackage{upgreek} % For making greek letters not italic
\RequirePackage{array} % For table array
\RequirePackage{tabularx}
% TeX Live 2026: colortbl + arydshln + tabularx. Fires only if the tex loads arydshln.
\ifdef{\AddToHook}{%
  \AddToHook{package/arydshln/after}[mdpi]{%
    \expandafter\def\csname endtabular*\endcsname{\endtabular}%
  }%
}{}
%   \mdpihdashline              full width
%   \mdpihdashline{2-3}         columns 2--3 (\cline syntax)
%   \mdpihdashline{5-5}         column 5 only
%   e.g. \mdpihdashline[RGB]{191,191,191}{2-3}
%    e.g. \mdpicline[RGB]{191,191,191}{2-3}  solid; fill omitted cols (multirow+cellcolor)
\newdimen\mdpidashlinedash \mdpidashlinedash=3pt
\newdimen\mdpidashlinegap  \mdpidashlinegap=3pt
\def\mdpi@hdash@model{}
\def\mdpi@hdash@color{}
\newcount\mdpi@tblcol
\preto\CT@setup{%
  \global\advance\mdpi@tblcol\@ne
  \global\expandafter\let\csname mdpi@cc@\the\mdpi@tblcol\endcsname\relax}
\let\mdpi@orig@CT@@do@color\CT@@do@color
\def\CT@@do@color{%
  \protected@xdef\mdpi@cc@tmp{\current@color}%
  \global\expandafter\let\csname mdpi@cc@\the\mdpi@tblcol\endcsname\mdpi@cc@tmp
  \mdpi@orig@CT@@do@color}
\@ifundefined{IfHookExistsTF}
  {\preto\@arraycr{\global\mdpi@tblcol\z@}}
  {\IfHookExistsTF{tbl/row/init}
     {\AddToHook{tbl/row/init}{\global\mdpi@tblcol\z@}}
     {\preto\@arraycr{\global\mdpi@tblcol\z@}}}
\def\mdpi@fill@saved#1{%
  \begingroup
    \expandafter\let\expandafter\current@color\csname mdpi@cc@#1\endcsname
    \set@color
    \leaders\hrule\@height\arrayrulewidth\hfill
  \endgroup}
\def\mdpi@fill@omitted#1{%
  \ifx\mdpi@hdash@color\@empty
    \ifcsname mdpi@cc@#1\endcsname
      \expandafter\ifx\csname mdpi@cc@#1\endcsname\relax
      \else
        \mdpi@fill@saved{#1}%
      \fi
    \fi
  \else
    \mdpi@hdash@coloredrule
  \fi}
\def\mdpi@omitprefix#1#2{%
  \ifnum#1<#2\relax
    \mdpi@fill@omitted{#1}%
    \@firstofone{&\omit}%
    \expandafter\mdpi@omitprefix\expandafter{\the\numexpr#1+1\relax}{#2}%
  \fi}
\def\mdpihdashline{%
  \noalign{\ifnum0=`}\fi
  \@ifnextchar[\mdpi@hdashline@opt{%
    \@ifnextchar\bgroup\mdpi@hdashline@cols\mdpi@hdashline@full}}
\def\mdpi@hdashline@full{%
  \hbox to \hsize{\xleaders\hbox{%
    \rule{\mdpidashlinedash}{\arrayrulewidth}\kern\mdpidashlinegap}\hfill}%
  \ifnum0=`{\fi}}
\def\mdpi@hdashline@opt[#1]#2#3{%
  \gdef\mdpi@hdash@model{#1}%
  \gdef\mdpi@hdash@color{#2}%
  \ifnum0=`{\fi}%
  \mdpi@hdashline@do#3\@nil}
\def\mdpi@hdashline@cols#1{%
  \gdef\mdpi@hdash@model{}%
  \gdef\mdpi@hdash@color{}%
  \ifnum0=`{\fi}%
  \mdpi@hdashline@do#1\@nil}
\def\mdpi@hdash@box{%
  \vrule\@height\arrayrulewidth\@width\mdpidashlinedash
  \kern\mdpidashlinegap}
\def\mdpi@hdash@coloredrule{%
  \ifx\mdpi@hdash@model\@empty
    {\color{\mdpi@hdash@color}\leaders\hrule\@height\arrayrulewidth\hfill}%
  \else
    {\color[\mdpi@hdash@model]{\mdpi@hdash@color}\leaders\hrule\@height\arrayrulewidth\hfill}%
  \fi}
\def\mdpi@hdashline@do#1-#2\@nil{%
  \omit
  \mdpi@omitprefix{1}{#1}%
  \@multicnt#2%
  \advance\@multicnt-#1%
  \advance\@multispan\@ne
  \xleaders\hbox{\mdpi@hdash@box}\hfill
  \cr
}
\newcommand\mdpihdashlinewidth[1]{%
  \noalign{\hbox to #1{\xleaders\hbox{%
    \rule{\mdpidashlinedash}{\arrayrulewidth}\kern\mdpidashlinegap}\hfill}}}
\def\mdpihdashlinefrom{%
  \noalign{\ifnum0=`}\fi
  \@ifnextchar[\mdpi@hdashlinefrom@opt\mdpi@hdashlinefrom@plain}
\def\mdpi@hdashlinefrom@opt[#1]#2#3#4{%
  \hbox{%
    {\color[#1]{#4}\vrule height\arrayrulewidth width #2\relax}%
    \hbox to #3{\xleaders\hbox{%
      \rule{\mdpidashlinedash}{\arrayrulewidth}\kern\mdpidashlinegap}\hfill}%
  }%
  \ifnum0=`{\fi}}
\def\mdpi@hdashlinefrom@plain#1#2#3{%
  \hbox{%
    {\color{#3}\vrule height\arrayrulewidth width #1\relax}%
    \hbox to #2{\xleaders\hbox{%
      \rule{\mdpidashlinedash}{\arrayrulewidth}\kern\mdpidashlinegap}\hfill}%
  }%
  \ifnum0=`{\fi}}
\def\mdpicline{%
  \noalign{\ifnum0=`}\fi
  \@ifnextchar[\mdpi@cline@opt{%
    \@ifnextchar\bgroup\mdpi@cline@cols\mdpi@cline@full}}
\def\mdpi@cline@full{%
  {\CT@arc@\hrule\@height\arrayrulewidth}%
  \ifnum0=`{\fi}}
\def\mdpi@cline@opt[#1]#2#3{%
  \gdef\mdpi@hdash@model{#1}%
  \gdef\mdpi@hdash@color{#2}%
  \ifnum0=`{\fi}%
  \mdpi@cline@do#3\@nil}
\def\mdpi@cline@cols#1{%
  \gdef\mdpi@hdash@model{}%
  \gdef\mdpi@hdash@color{}%
  \ifnum0=`{\fi}%
  \mdpi@cline@do#1\@nil}
\def\mdpi@cline@do#1-#2\@nil{%
  \omit
  \mdpi@omitprefix{1}{#1}%
  \@multicnt#2%
  \advance\@multicnt-#1%
  \advance\@multispan\@ne
  {\CT@arc@\leaders\hrule\@height\arrayrulewidth\hfill}%
  \cr
}
\RequirePackage{pbox} % For biography environment
\RequirePackage{ragged2e} % For command \justifying
\RequirePackage[subfigure,titles]{tocloft} % titles: TOC heading is \section* (same after-skip as body).
\RequirePackage{marginnote} % For left column
\reversemarginpar % To have the left column on the left side
\RequirePackage{marginfix} % For command \clearmargin for manually moving the left column to the next page
\RequirePackage{enotez} % For endnotes
\RequirePackage{xstring} % For citation in left column
\RequirePackage[labelformat=simple]{subfig} % Support to add subfigures
\renewcommand\thesubfigure{\normalfont\palatinofont(\textbf{\alph{subfigure}})} % Change subfigure label format
\RequirePackage{alphalph} % Provide double letters numbers
\graphicspath{{./Definitions/}{./Figures/}{./Figure/}{./figures/}{./figure/}}
\RequirePackage[normalem]{ulem} % \uuline in abstract
\RequirePackage{wasysym}
\RequirePackage{mathcomp} % permille
\RequirePackage{pifont}
\RequirePackage{bm}
\RequirePackage{bbm}
\makeatletter
\def\T@n@@nc@d@ngM@cr@M@d{}
\def\LY@n@@nc@d@ngM@cr@M@d{}
\let\mdpi@orignewcommand\newcommand
\let\newcommand\providecommand
\RequirePackage{verse}
\let\newcommand\mdpi@orignewcommand
\renewcommand*{\theHpoemline}{\arabic{verse@envctr}.\arabic{poemline}}
\newsavebox\foobox
\newcommand{\slantbox}[2][.2]{\mbox{%
        \sbox{\foobox}{#2}%
        \hskip\wd\foobox
        \pdfsave
        \pdfsetmatrix{1 0 #1 1}%
        \llap{\usebox{\foobox}}%
        \pdfrestore
}}
\let\mdpi@oldblacktriangledown\blacktriangledown
\renewcommand{\dagger}{\mathchar"2279}
\renewcommand{\ddagger}{\mathchar"227A}
\newcommand{\mmathit}[1]{%
  \ifthenelse{\equal{#1}{\ln}}{\mathit{ln}}{%
    \ifthenelse{\equal{#1}{\max}}{\mathit{max}}{\mathit{#1}}%
  }%
}
\robustify{\footnote}

%% OPTIONS
% For transition period to change back to continuous page numbers
\def\@continuouspages{}
\newcommand{\continuouspages}[1]{\gdef\@continuouspages{#1}}

%% To choose the journal
% All journals (website name, full name, short name, DOI abbreviation, and ISSN + choice of continuous page numbers) are defined in an extra file. 
\gdef\@journal{notspecified}
\gdef\@journalfull{Journal Not Specified}
\gdef\@journalshort{Journal Not Specified}
\gdef\@doiabbr{}
\gdef\@ISSN{}
\gdef\@societyowner{}
\gdef\@journaltype{ACS}
\input{Definitions/journalnames}
\DeclareOption{journal}{\ClassWarning{mdpi}{You used an invalid journal name or you have not specified the journal. The first option of the documentclass command specifies the journal. The word 'journal' should be replaced by one of the journal names specified in template.tex (in the comment 'Choose between the following MDPI journal').}} 

%% To choose the type of manuscript
\DeclareOption{abstract}{\gdef\@arttype{Abstract}}
\DeclareOption{addendum}{\gdef\@arttype{Addendum}}
\DeclareOption{article}{\gdef\@arttype{Article}}
\DeclareOption{benchmark}{\gdef\@arttype{Benchmark}}
\DeclareOption{book}{\gdef\@arttype{Book}}
\DeclareOption{bookreview}{\gdef\@arttype{Book Review}}
\DeclareOption{briefcommunication}{\gdef\@arttype{Brief Communication}}
\DeclareOption{briefreport}{\gdef\@arttype{Brief Report}}
\DeclareOption{casereport}{\gdef\@arttype{Case Report}}
\DeclareOption{changes}{\gdef\@arttype{Changes}}
\DeclareOption{clinicopathologicalchallenge}{\gdef\@arttype{Clinicopathological Challenge}}
\DeclareOption{comment}{\gdef\@arttype{Comment}}
\DeclareOption{commentary}{\gdef\@arttype{Commentary}}
\DeclareOption{communication}{\gdef\@arttype{Communication}}
\DeclareOption{conceptpaper}{\gdef\@arttype{Concept Paper}}
\DeclareOption{conferenceproceedings}{\gdef\@arttype{Proceedings}}
\DeclareOption{conferencereport}{\gdef\@arttype{Conference Report}}
\DeclareOption{correction}{\gdef\@arttype{Correction}}
\DeclareOption{creative}{\gdef\@arttype{Creative}}
\DeclareOption{datadescriptor}{\gdef\@arttype{Data Descriptor}}
\DeclareOption{discussion}{\gdef\@arttype{Discussion}}
\DeclareOption{editorial}{\gdef\@arttype{Editorial}}
\DeclareOption{entry}{\gdef\@arttype{Entry}}
\DeclareOption{erratum}{\gdef\@arttype{Erratum}}
\DeclareOption{essay}{\gdef\@arttype{Essay}}
\DeclareOption{expressionofconcern}{\gdef\@arttype{Expression of Concern}}
\DeclareOption{extendedabstract}{\gdef\@arttype{Extended Abstract}}
\DeclareOption{fieldguide}{\gdef\@arttype{Field Guide}}
\DeclareOption{giantsinurology}{\gdef\@arttype{Giants in Urology}}
\DeclareOption{guidelines}{\gdef\@arttype{Guidelines}}
\DeclareOption{hypothesis}{\gdef\@arttype{Hypothesis}}
\DeclareOption{interestingimages}{\gdef\@arttype{Interesting Images}}
\DeclareOption{letter}{\gdef\@arttype{Letter}}
\DeclareOption{meetingreport}{\gdef\@arttype{Meeting Report}}
\DeclareOption{monograph}{\gdef\@arttype{Monograph}}
\DeclareOption{newbookreceived}{\gdef\@arttype{New Book Received}}
\DeclareOption{obituary}{\gdef\@arttype{Obituary}}
\DeclareOption{opinion}{\gdef\@arttype{Opinion}}
\DeclareOption{patentsummary}{\gdef\@arttype{Patent Summary}}
\DeclareOption{perspective}{\gdef\@arttype{Perspective}}
\DeclareOption{proceedingpaper}{\gdef\@arttype{Proceeding Paper}}
\DeclareOption{projectreport}{\gdef\@arttype{Project Report}}
\DeclareOption{protocol}{\gdef\@arttype{Protocol}}
\DeclareOption{registeredreport}{\gdef\@arttype{Registered Report}}
\DeclareOption{reply}{\gdef\@arttype{Reply}}
\DeclareOption{retraction}{\gdef\@arttype{Retraction}}
\DeclareOption{review}{\gdef\@arttype{Review}}
\DeclareOption{shortnote}{\gdef\@arttype{Short Note}}
\DeclareOption{studyprotocol}{\gdef\@arttype{Study Protocol}}
\DeclareOption{supfile}{\gdef\@arttype{Supfile}}
\DeclareOption{systematicreview}{\gdef\@arttype{Systematic Review}}
\DeclareOption{technicalnote}{\gdef\@arttype{Technical Note}}
\DeclareOption{tutorial}{\gdef\@arttype{Tutorial}}
\DeclareOption{urologyaroundtheworld}{\gdef\@arttype{Urology around the World}}
\DeclareOption{viewpoint}{\gdef\@arttype{Viewpoint}}

%% To choose the status of the manuscript
\DeclareOption{submit}{\gdef\@status{submit}}
\DeclareOption{accept}{\gdef\@status{accept}}

%% To choose the whether there is one or more authors
\DeclareOption{oneauthor}{\gdef\@authornum{author}}
\DeclareOption{moreauthors}{\gdef\@authornum{authors}}

%% Add the chosen options to the class
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}

%% Defaults
\ExecuteOptions{notspecified,10pt,a4paper,article,submit,oneauthor}

%% Process options
\ProcessOptions\relax

%% MORE DECLARATIONS

%%% Book contributions based on the article type
\newcommand{\isBookContribution}{%
	\ifthenelse{\equal{\@arttype}{Book}%
	\OR \equal{\@arttype}{Monograph}%
	}%
}

\newcommand{\isMonograph}{%
       \ifthenelse{\equal{\@arttype}{Monograph}%
	}%
}

\newcommand{\isPreprints}{%
        \ifthenelse{\equal{\@journal}{preprints}%
         \OR \equal{\@journal}{preprintschicago}%
         \OR \equal{\@journal}{preprintsapa}%
	}%
}

%% Short date block (proceedings-style journals); long = Received/Revised/Accepted/Published.
\def\@journaldatesblock{long}
\ifthenelse{\equal{\@journal}{proceedings}%
  \OR \equal{\@journal}{chemproc}%
  \OR \equal{\@journal}{engproc}%
  \OR \equal{\@journal}{eesp}%
  \OR \equal{\@journal}{materproc}%
  \OR \equal{\@journal}{blsf}%
  \OR \equal{\@journal}{msf}%
  \OR \equal{\@journal}{psf}%
  \OR \equal{\@journal}{csmf}}{%
  \def\@journaldatesblock{short}%
}{}

%%%% Maths environments
\RequirePackage{amsthm}
\newtheoremstyle{mdpi}% name
{12pt}% space above
{12pt}% space below
{\itshape}% body font
{}% indent amount 1
{\bfseries}% theorem head font
{.}% punctuation after theorem head
{.5em}% space after theorem head
{}% theorem head spec (can be left empty, meaning `normal')

\renewcommand{\qed}{\unskip\nobreak\quad\qedsymbol} %% This places the symbol right after the text instead of placing it at the end on the line.

\renewenvironment{proof}[1][\proofname]{\par %% \proofname allows to have "Proof of my theorem"
  \pushQED{\qed}%
  \normalfont \topsep6\p@\@plus6\p@\relax
  \trivlist
  \item[\hskip\labelsep
        \bfseries %% "Proof" is bold
    #1\@addpunct{.}]\ignorespaces %% Period instead of colon
}{%
  \popQED\endtrivlist\@endpefalse
}

 \theoremstyle{mdpi}
 \newcounter{theorem}
 \setcounter{theorem}{0}
 \newtheorem{Theorem}[theorem]{Theorem}
 
 \newcounter{lemma}
 \setcounter{lemma}{0}
 \newtheorem{Lemma}[lemma]{Lemma}
 
 \newcounter{corollary}
 \setcounter{corollary}{0}
 \newtheorem{Corollary}[corollary]{Corollary}
 
 \newcounter{proposition}
 \setcounter{proposition}{0}
 \newtheorem{Proposition}[proposition]{Proposition}
 
 \newcounter{characterization}
 \setcounter{characterization}{0}
 \newtheorem{Characterization}[characterization]{Characterization}
 
 \newcounter{property}
 \setcounter{property}{0}
 \newtheorem{Property}[property]{Property}
 
 \newcounter{problem}
 \setcounter{problem}{0}
 \newtheorem{Problem}[problem]{Problem}
 
 \newcounter{example}
 \setcounter{example}{0}
 \newtheorem{Example}[example]{Example}
 
 \newcounter{remark}
 \setcounter{remark}{0}
 \newtheorem{Remark}[remark]{Remark}
 
 \newcounter{definition}
 \setcounter{definition}{0}
 \newtheorem{Definition}[definition]{Definition}
 
 \newcounter{hypothesis}
 \setcounter{hypothesis}{0}
 \newtheorem{Hypothesis}[hypothesis]{Hypothesis}

 \newcounter{notation}
 \setcounter{notation}{0}
 \newtheorem{Notation}[notation]{Notation}
 
 \newcounter{assumption}
 \setcounter{assumption}{0}
 \newtheorem{Assumption}[assumption]{Assumption}
 
 \newcounter{algorithm}
 \setcounter{algorithm}{0}
 \newtheorem{Algorithm}[algorithm]{Algorithm}
 
 % Define left/right mark in math environment
\let\originalleft\left
\let\originalright\right
\renewcommand{\left}{\mathopen{}\mathclose\bgroup\originalleft}
\renewcommand{\right}{\aftergroup\egroup\originalright} 

%%%% Chicago style journals
\newcommand{\isChicagoStyle}{%
	\ifthenelse{\equal{\@journaltype}{Chicago}
	}
}

%%%% APA style journals
\newcommand{\isAPAStyle}{%
	\ifthenelse{\equal{\@journaltype}{APA}
	}
}

%%%% Chicago style journals
\newcommand{\isAPAandChicago}{%
	\ifthenelse{\equal{\@journaltype}{APA} 
		\OR \equal{\@journaltype}{Chicago}
	}
}

%%%% References
\isAPAStyle{%
\RequirePackage[natbibapa]{Definitions/mdpi_apacite} % Only used for APA style journals
          }{%
          \RequirePackage[sort&compress,sectionbib]{natbib}
} % Option sectionbib is for optionally organizing references using sections (author request)

\renewcommand\NAT@set@cites{%
  \ifNAT@numbers
    \ifNAT@super \let\@cite\NAT@citesuper
       \def\NAT@mbox##1{\unskip\nobreak\textsuperscript{##1}}%
       \let\citeyearpar=\citeyear
       \let\NAT@space\relax
       \def\NAT@super@kern{\kern\p@}%
    \else
       \let\NAT@mbox=\mbox
       \let\@cite\NAT@citenum
       \let\NAT@space\relax
       \let\NAT@super@kern\relax
    \fi
    \let\@citex\NAT@citexnum
    \let\@biblabel\NAT@biblabelnum
    \let\@bibsetup\NAT@bibsetnum
    \renewcommand\NAT@idxtxt{\NAT@name\NAT@spacechar\NAT@open\NAT@num\NAT@close}%
    \def\natexlab##1{}%
    \def\NAT@penalty{\penalty\@m}%
  \else
    \let\@cite\NAT@cite
    \let\@citex\NAT@citex
    \let\@biblabel\NAT@biblabel
    \let\@bibsetup\NAT@bibsetup
    \let\NAT@space\NAT@spacechar
    \let\NAT@penalty\@empty
    \renewcommand\NAT@idxtxt{\NAT@name\NAT@spacechar\NAT@open\NAT@date\NAT@close}%
    \def\natexlab##1{##1}%
  \fi}

\isAPAStyle{%
      \bibliographystyle{Definitions/mdpi_apacite}
          }{%
              \isChicagoStyle{%
	        \bibliographystyle{Definitions/mdpi_chicago}
	        \bibpunct{(}{)}{;}{x}{}{,}%
	        }{%
	            \bibliographystyle{Definitions/mdpi}
	            \bibpunct{[}{]}{,}{n}{}{,}%
       }%
}

%%%%% Hyperlinks
%% Define color for citations
\definecolor{bluecite}{HTML}{0875b7}

%% crefname definitions
\newcommand{\crefnameDefinitions}{
	\crefname{figure}{Figure}{Figures}
	\crefname{table}{Table}{Tables}
	\crefname{section}{Section}{Sections}
	\crefname{appendix}{Appendix}{Appendices}
	\crefname{scheme}{Scheme}{Schemes}
	\crefname{chart}{Chart}{Charts}
	\crefname{paragraph}{Section}{Sections}
	\crefname{graph}{Graph}{Graphs}
	\crefname{boxenv}{Box}{Boxes}
	\crefname{listing}{Listing}{Listings}
	\crefname{theorem}{Theorem}{Theorems}
	\crefname{lemma}{Lemma}{Lemmas}
	\crefname{corollary}{Corollary}{Corollaries}
	\crefname{proposition}{Proposition}{Propositions}
	\crefname{characterization}{Characterization}{Characterizations}
	\crefname{property}{Property}{Properties}
	\crefname{problem}{Problem}{Problems}
	\crefname{example}{Example}{Examples}
	\crefname{remark}{Remark}{Remarks}
	\crefname{definition}{Definition}{Definitions}
	\crefname{hypothesis}{Hypothesis}{Hypotheses}
	\crefname{notation}{Notation}{Notations}
	\crefname{assumption}{Assumption}{Assumptions}
	\crefname{algorithm}{Algorithm}{Algorithms}
	% amsthm writes the environment name (Theorem, Lemma, ...) into @cref labels;
	% alias Capitalized environments to the lowercase types defined above.
	% Required for TeX Live 2023 and 2026 (cleveref + First Aid).
	\crefalias{Theorem}{theorem}%
	\crefalias{Lemma}{lemma}%
	\crefalias{Corollary}{corollary}%
	\crefalias{Proposition}{proposition}%
	\crefalias{Characterization}{characterization}%
	\crefalias{Property}{property}%
	\crefalias{Problem}{problem}%
	\crefalias{Example}{example}%
	\crefalias{Remark}{remark}%
	\crefalias{Definition}{definition}%
	\crefalias{Hypothesis}{hypothesis}%
	\crefalias{Notation}{notation}%
	\crefalias{Assumption}{assumption}%
	\crefalias{Algorithm}{algorithm}%
}

% After TeXLive 2021, \AddToHook{begindocument} is needed to make sure that hyperref is loaded last. \ifdef{\AddToHook{begindocument}}{ is needed for backwards-compatibility because \AddToHook{begindocument} did not yet exist in 2020.
% After TeXLive 2022, \AddToHook{begindocument/before}{} is needed and  \DeclareHookRule{begindocument}{hyperref}{before}{mdpi} needs to be added because of the new version of hyperref.
\newcommand{\hyperrefpackage}{
      \isBookContribution{%
	\RequirePackage[unicode=true,
	bookmarksopen={true},
	pdffitwindow=true, 
	colorlinks=true, 
	linkcolor=black, 
	citecolor=black, 
	urlcolor=black, 
	hyperfootnotes=false, 
	pdfstartview={FitH},
	pdfpagemode=UseNone,
	pdfpagelabels]{hyperref}
	}{
	\ifthenelse{\equal{\@journal}{laws}}{
	\RequirePackage[unicode=true,
	bookmarksopen={true},
	pdffitwindow=true, 
	colorlinks=true, 
	linkcolor=bluecite, 
	citecolor=bluecite, 
	urlcolor=bluecite, 
	hyperfootnotes=false, 
	pdfstartview={FitH},
	pdfpagemode= UseNone]{hyperref}
	}{
	\RequirePackage[unicode=true,
	bookmarksopen={true},
	pdffitwindow=true, 
	colorlinks=true, 
	linkcolor=bluecite, 
	citecolor=bluecite, 
	urlcolor=bluecite, 
	hyperfootnotes=true, 
	pdfstartview={FitH},
	pdfversion=1.7,
	pdfpagemode= UseNone]{hyperref}
	} 
}
\RequirePackage[capitalise,noabbrev]{cleveref}
}
%% To correct the "First Aid for cleveref" after 2025 version.
\newif\ifmdpiappendix
\mdpiappendixfalse

%% To repaire the cref citation format.
\newcommand{\crefAppendixFix}{%
	\@ifundefined{mdpi@firstaid@cref@updatelabeldata}{%
		\@ifundefined{firstaid@cref@updatelabeldata}{}{%
			\let\mdpi@firstaid@cref@updatelabeldata\firstaid@cref@updatelabeldata
			\renewcommand{\firstaid@cref@updatelabeldata}[1]{%
				\mdpi@firstaid@cref@updatelabeldata{##1}%
				\ifmdpiappendix
					\expandafter\mdpi@cref@appendixsentinel\cref@gcurrentlabel@temp\@nil
				\fi%
			}%
		}%
	}{}%
}

\def\mdpi@cref@appendixsentinel[#1][#2][#3]#4\@nil{%
	\ifx\@empty#3\@empty%
		\def\mdpi@cref@prefix{2147483647}%
	\else%
		\edef\mdpi@cref@prefix{2147483647,#3}%
	\fi%
	\protected@xdef\cref@gcurrentlabel@temp{[#1][#2][\mdpi@cref@prefix]#4}%
}

\ifdef{\AddToHook}{
\DeclareHookRule{begindocument}{hyperref}{before}{mdpi}
	\AddToHook{begindocument/before}{ 
		\hyperrefpackage
		 \crefnameDefinitions
		 \crefAppendixFix
		\RequirePackage[T5,T1]{fontenc}
%%%\usepackage[russian,english]{babel} %% Please comment out when you used texlive 2023 with polyglossia
		\RequirePackage{fontspec}
		\setmainfont{Palatino Linotype}
		\RequirePackage{polyglossia}
		\setmainlanguage{english}
		\setotherlanguage{hebrew}
		\setotherlanguage{arabic}
		\defaultfontfeatures{Ligatures=TeX}
		\newfontfamily\palatinofont{Palatino Linotype}
		\newfontfamily\rmfont{Times New Roman}
		\newfontfamily\hebrewfont{Times New Roman}[Script=Hebrew]
		\newfontfamily\arabicfont{Times New Roman}[Script=Arabic]
		\newfontfamily\rufont{Palatino Linotype}[Script=Cyrillic]
		\newfontfamily\simsun{SimSun}
		\newfontfamily\koreanfont{Malgun Gothic}
		\RequirePackage{mathtools}
		\newtagform{New}[]{\palatinofont (}{)}
		\usetagform{New}
		%\RequirePackage{bidi} %% Can be added or not in texlive 2023
		% bidi (via polyglossia RTL) still uses \UseMathForPositioningText in \@tabular;
		% LaTeX 2026-06-01+ no longer defines it unless latex-lab tagging is loaded.
		\providecommand\UseMathForPositioningText{}
		\makeatletter
		%%%% Bibliography
		\renewcommand\bibname{References} % Backwards compatibility for book production
		\renewcommand\@biblabel[1]{#1.\hfill}
		\def\thebibliography#1{
		\emergencystretch 2em
		\@ifundefined{mdpi@ttl@addcontentsline@orig}{}{\let\ttl@addcontentsline\mdpi@ttl@addcontentsline@orig}%
		\titleformat {\section} [block] {\raggedright \fontsize{12}{12}\selectfont\bfseries} {} {0pt} {}
		\isBookContribution{}{% to remove the section from the TOC in books
		\@ifundefined{phantomsection}{}{\phantomsection}%
		\addcontentsline{toc}{section}{\@reftitle}%
		\section*{\@reftitle}%
		}
		\fontsize{9}{11}\selectfont
		\list{{\arabic{enumi}}}{\def\makelabel##1{\hss{##1}}
		\topsep=0\p@
		\parsep=0\p@
		\partopsep=0\p@
		\itemsep=0\p@
		\labelsep=1.5mm
		\isAPAandChicago{%
		\ifthenelse{\equal{\@externalbibliography}{\@empty}}{%
		\itemindent=-7.7mm
		}{%
		\itemindent=-3.3mm}%
		}{%
		\itemindent=0\p@}
		\settowidth\labelwidth{\footnotesize[#1]}%
		\leftmargin\labelwidth
		\advance\leftmargin\labelsep
		\usecounter{enumi}}
		}
		\let\endthebibliography=\endlist
%%%% Maketitle part 1: Logo, Arttype, Title, Author
\renewcommand{\@maketitle}{
	\isBookContribution{% for books we have no logos, article type and narrow column
            }{% for journals and preprints we have logos, article type and narrow column
		\ifthenelse{\equal{\@leftcolumnsplit}{\@empty}}{% Default option for the left column
			\marginnote[\contentleftcolumn]{}[\MyLen] % Bottom aligned
			}{%
		}
		\isPreprints{\vspace{0.92cm}}{%
		\begin{adjustwidth}{-\extralength}{}
		}
	}
	\begin{flushleft}
	\ifthenelse{\equal{\@arttype}{Supfile}}{%
		\fontsize{18}{18}\selectfont
		\raggedright
		\hyphenpenalty=10000
		\tolerance=1000
		\noindent\textbf{Supplementary Materials: \@Title}%
		\par
		\vspace{12pt}
		\fontsize{10}{10}\selectfont
		\noindent\boldmath\bfseries{\@Author}
		}{%
		\isBookContribution{}{%
			\vspace*{-1.75cm}
		}
		{%0
		\ifthenelse{\equal{\@journal}{preprints}
		\OR \equal{\@journal}{preprintschicago}
		\OR \equal{\@journal}{preprintsapa}
			\OR \equal{\@arttype}{Book}
			\OR \equal{\@arttype}{Monograph}}{}{
				\vspace{-2 pt}%
				\ifthenelse{\equal{\@status}{submit}}{%	
					\hfill \href{https://www.mdpi.com}{%
					\includegraphics[height=1cm]{Definitions/logo-mdpi.eps}}%
					}{
					\href{https://www.mdpi.com/journal/\@journal}{
					\includegraphics[height=1.2cm]{Definitions/\@journal-logo.eps}}%
					\hfill
					\ifthenelse{\equal{\@IsAssociation}{\@empty} \OR \isundefined{\@IsAssociation}}{%
					\ifthenelse{\equal{\@journal}{ijom}}{%
						\href{https://www.mdpi.com}{\includegraphics[height=1cm]{Definitions/logo-mdpi-ijom.eps}}
						}{
					\ifthenelse{\equal{\@journal}{siuj}}{%
						\href{https://www.mdpi.com}{\includegraphics[height=1cm]{Definitions/logo-mdpi-siuj.eps}}
						}{
						\ifthenelse{\equal{\@journal}{scipharm}}{%
							\href{https://www.mdpi.com}{\includegraphics[height=1cm]{Definitions/logo-mdpi-scipharm.eps}}%
						}{%
							\href{https://www.mdpi.com}{\includegraphics[height=1cm]{Definitions/logo-mdpi.eps}}%
							}			
				                 }%				
				            }%				
				        }{	
				\href{https://www.mdpi.com}{\includegraphics[height=1cm]{Definitions/logo-mdpi-\@journal.eps}}%	
				      }%		
			      }%	
				\par
				\rule{\fulllength}{0.4pt}%
			}%
		\par
		}%0
		{%1
    		\vspace{14pt}
    		\fontsize{10}{10}\selectfont
		\isBookContribution{}{%
			\textit{\@arttype}%
			}%	
 	   	\par
    		}%1
    		{%2
  	  	\fontsize{18}{18}\selectfont
		\hyphenpenalty=10000
		\tolerance=1000
   	 	\isMonograph{}{%
   	 	       \boldmath\bfseries{\@Title}%
		       }%
   	 	\par
   	 	\vspace{12pt}
   	 	}%2
		\ifthenelse{\equal{\@longauthorlist}{\@empty}}{%
			}{%
			\end{flushleft}%
		\isPreprints{}{%
			\end{adjustwidth}%
			}
			\vspace{-2.5pt}
		}
   		{%3
		\hyphenpenalty=10000
		\tolerance=1000
   	 	\isMonograph{}{%
    		\boldmath\bfseries{\@Author}
             \ifthenelse{\equal{\@arttype}{Book}}{\vspace{-12pt}}{}
		       }%    		     
    		\par
		\vspace{12pt}
    		}%3
		}%
	\ifthenelse{\equal{\@longauthorlist}{\@empty}}{%
		\end{flushleft}%
		}{%
	}%
	\isBookContribution{}{%
		\ifthenelse{\equal{\@longauthorlist}{\@empty}}{%
		\isPreprints{}{%
			\end{adjustwidth}%
			}
			}{%
		}
	}
		\ifthenelse{\equal{\@leftcolumnsplit}{\@empty}}{% Left column split
			}{
			\marginnote[\contentleftcolumn]{}% Alignment with the affiliations
		}
	 \isMonograph{\vspace{-2cm}}{}	
	}
		
%%%% Metadata
\newcommand{\org@maketitle}{}% LATEX-Check
\let\org@maketitle\maketitle
\def\maketitle{%
	\hypersetup{
		pdftitle={\@Title},
		pdfsubject={\@abstract},
		pdfkeywords={\@keyword},
		pdfauthor={\@AuthorNames}
	}%
	\org@maketitle
}	
		}
	}{
	       \hyperrefpackage
              \crefnameDefinitions
              \crefAppendixFix
		% TeX Live 2017/2020: no \AddToHook; load fonts after geometry (end of preamble).
		\AtEndPreamble{%
			\let\mdpi@saved@maketitle\@maketitle
			\RequirePackage[T5,T1]{fontenc}%
			\RequirePackage{fontspec}%
			\setmainfont{Palatino Linotype}%
			\RequirePackage{polyglossia}%
			\setmainlanguage{english}%
			\setotherlanguage{hebrew}%
			\setotherlanguage{arabic}%
			\defaultfontfeatures{Ligatures=TeX}%
			\newfontfamily\palatinofont{Palatino Linotype}%
			\newfontfamily\rmfont{Times New Roman}%
			\newfontfamily\hebrewfont{Times New Roman}[Script=Hebrew]%
			\newfontfamily\arabicfont{Times New Roman}[Script=Arabic]%
			\newfontfamily\rufont{Palatino Linotype}[Script=Cyrillic]%
			\newfontfamily\simsun{SimSun}%
			\newfontfamily\koreanfont{Malgun Gothic}%
			\RequirePackage{mathtools}%
			\newtagform{New}[]{\palatinofont (}{)}%
			\usetagform{New}%
			\providecommand\UseMathForPositioningText{}%
			\let\@maketitle\mdpi@saved@maketitle
		}%
}
%% To have the possibility to change the urlcolor
\newcommand{\changeurlcolor}[1]{\hypersetup{urlcolor=#1}} 

\ifdefined\XeTeXversion
    \typeout{Check out XeLaTex!}
    \else
    \pdfminorversion=7  % Set PDF version
\fi

%% Cleveref definitions
\newcommand{\cleverefDefinitions}{
	\crefrangelabelformat{figure}{##3##1##4--##5##2##6} % double # for nesting inside \newcommand
	\crefrangelabelformat{table}{##3##1##4--##5##2##6}
	\crefrangelabelformat{section}{##3##1##4--##5##2##6}	
	\crefrangelabelformat{appendix}{##3##1##4--##5##2##6}
	\crefrangelabelformat{scheme}{##3##1##4--##5##2##6}
	\crefrangelabelformat{chart}{##3##1##4--##5##2##6}
	\crefrangelabelformat{graph}{##3##1##4--##5##2##6}
}

\newcommand{\crefrangeconjunction}{--}
\newcommand{\fig}[1]{Figure~\ref{#1}}
\newcommand{\tabref}[1]{Table~\ref{#1}}
\newcommand{\sect}[1]{Section~\ref{#1}}
\newcommand{\app}[1]{Appendix~\ref{#1}}
\newcommand{\sche}[1]{Scheme~\ref{#1}}
\newcommand{\cchart}[1]{Chart~\ref{#1}}
\newcommand{\equ}[1]{\ref{#1}}
\newcommand{\boxref}[1]{Box~\ref{#1}}
\newcommand{\cgraph}[1]{Graph~\ref{#1}}

%%%%% Endnotes
\setenotez{backref=true}
\isBookContribution{}{\setenotez{totoc=section}}
\DeclareInstance{enotez-list}{custom}{paragraph}{
	format=\fontsize{9}{11}\selectfont\leftskip0.76cm,
      number=\textsuperscript{\makebox[6mm][l]{#1}},
	notes-sep=0pt
}
\newcounter{mdpi@endnotecount}
\ifdef{\AddToHook}{%
  \AddToHook{cmd/endnote/before}{\stepcounter{mdpi@endnotecount}}%
  \AddToHook{cmd/endnotemark/before}{\stepcounter{mdpi@endnotecount}}%
}{%
  \AtBeginDocument{%
    \let\mdpi@orig@endnote\endnote
    \def\endnote{\stepcounter{mdpi@endnotecount}\mdpi@orig@endnote}%
    \ifcsname endnotemark\endcsname
      \let\mdpi@orig@endnotemark\endnotemark
      \def\endnotemark{\stepcounter{mdpi@endnotecount}\mdpi@orig@endnotemark}%
    \fi
  }%
}
\newcommand{\MDPIprintendnotes}{%
  \ifnum\value{mdpi@endnotecount}=1
    \setenotez{list-name=Note}%
  \else
    \setenotez{list-name=Notes}%
  \fi
  \printendnotes[custom]%
}

%%%% Footnotes, for journal Laws
\RequirePackage{scrextend}
\setlength{\skip\footins}{0.6cm} % Increase space between text and footnote
\setlength{\footnotesep}{8pt} % Increase space between line and footnote
\deffootnote{1.5em}{0em}{\textsuperscript{\thefootnotemark}\quad} % Remove indent

%%%% Widows & orphans
\clubpenalty=10000
\widowpenalty=10000
\displaywidowpenalty=10000
\tolerance=1000 % slopiness / badness of the line breaking

%%%% To avoid "Output-loop.." compile bug
\maxdeadcycles=10000

% line and word spacing
\linespread{1.165}

% Indents & Commands for hanging indent
\setlength{\parindent}{0.75cm}
\newcommand{\dist}{1.7em}
\newcommand{\mdpi@len@dist}{1.7em}
\newcommand{\mdpi@len@distshift}{0.85em}
\newdimen\mdpi@len@tmpa
\newcommand{\hang}{\hangafter=1\hangindent=\dist\noindent}

%%%% Front matter
% Command for checking for a question mark or exclamation mark in title
\def\instring#1#2{TT\fi\begingroup\edef\x{\endgroup\noexpand\in@{#1}{#2}}\x\ifin@}

\newcommand{\firstargument}{}
\def\@Title{Title}
\newcommand{\Title}[1]{\gdef\@Title{#1}}%
\def\@Author{Author}
\newcommand{\Author}[1]{\gdef\@Author{#1}}%
\def\@AuthorNames{}
\newcommand{\AuthorNames}[1]{\gdef\@AuthorNames{#1}}%
\newcommand{\firstpage}[1]{\gdef\@firstpage{#1}}
\newcommand{\doinum}[1]{\gdef\@doinum{#1}}
\providecommand\@pubvolume{0}
\providecommand\@articlenumber{0}

% DOI number
% Create command to add a leading zero if 1 digit
\newcommand\mdpi@mintwodigits[1]{%
  \ifnum#1<10 %
    0\number#1
     \else
    \number#1
  \fi
}

% Create command to add a leading zero if less then 5 digits
\newcommand\mdpi@minfourdigits[1]{%
  \ifnum#1<10 %
    000\number#1
  \else
    \ifnum#1<100 %
      00\number#1
    \else
      \ifnum#1<1000 %
        0\number#1
      \else
        \ifnum#1<10000 %
          \number#1
        \else
          \ifnum#1<100000 %
            \number#1
          \else
            error
          \fi
        \fi
      \fi
    \fi
  \fi
}

\ifthenelse{\equal{\@journal}{molbank}
	\OR \equal{\@journal}{chemproc}
	\OR \equal{\@journal}{engproc}
	\OR \equal{\@journal}{eesp}
	\OR \equal{\@journal}{materproc}
	\OR \equal{\@journal}{blsf}
	\OR \equal{\@journal}{msf}
	\OR \equal{\@journal}{psf}
	\OR \equal{\@journal}{csmf}
	}{
	\doinum{10.3390/\@articlenumber}
	}{
	\doinum{10.3390/\@doiabbr\@pubvolume\mdpi@mintwodigits\@issuenum\mdpi@minfourdigits\@articlenumber}
}

% For \@pubvolume, \@issuenum, and \@articlenumber: create command to cut leading zeros
\newcommand\cutdigits[1]{%
	\ifnum#1>0 %
		\number#1 
	\else
		\ifnum#1<10000 %
			\number#1
		\else             
			error
		\fi
	\fi
}

\newcommand{\pubvolume}[1]{\gdef\@pubvolume{\cutdigits{#1}}}
\newcommand{\pubyear}[1]{\gdef\@pubyear{#1}}
\newcommand{\copyrightyear}[1]{\gdef\@copyrightyear{#1}}
\def\@address{Address}
\newcommand{\address}[2][]{\renewcommand{\firstargument}{#1}\gdef\@address{#2}}
\newcommand{\corresfirstargument}{}
\def\@corres{}
\newcommand{\corres}[2][]{\renewcommand{\corresfirstargument}{#1}\gdef\@corres{#2}} 
\def\@conference{}
\newcommand{\conference}[1]{\gdef\@conference{#1}}%
\def\@abstract{}
\renewcommand{\abstract}[1]{\gdef\@abstract{#1}}
\def\@externaleditor{}
\newcommand{\externaleditor}[1]{\gdef\@externaleditor{#1}}
\def\@LSID{}
\newcommand{\LSID}[1]{\gdef\@LSID{#1}}
\def\@datereceived{}
\newcommand{\datereceived}[1]{\gdef\@datereceived{#1}} 
\def\@daterevised{}
\newcommand{\daterevised}[1]{\gdef\@daterevised{#1}} 
\def\@dateaccepted{}
\newcommand{\dateaccepted}[1]{\gdef\@dateaccepted{#1}} 
\def\@datepublished{}
\newcommand{\datepublished}[1]{\gdef\@datepublished{#1}} 
\def\@datecorrected{}
\newcommand{\datecorrected}[1]{\gdef\@datecorrected{#1}}
\def\@dateretracted{}
\newcommand{\dateretracted}[1]{\gdef\@dateretracted{#1}}
\def\@pacs{}
\newcommand{\PACS}[1]{\gdef\@pacs{#1}} 
\def\@msc{}
\newcommand{\MSC}[1]{\gdef\@msc{#1}} 
\def\@jel{}
\newcommand{\JEL}[1]{\gdef\@jel{#1}}
\def\@keyword{}
\newcommand{\keyword}[1]{\gdef\@keyword{#1}}
\def\@dataset{}
\newcommand{\dataset}[1]{\gdef\@dataset{#1}}
\def\@datasetlicense{}
\newcommand{\datasetlicense}[1]{\gdef\@datasetlicense{#1}}
\def\@featuredapplication{}
\long\def\featuredapplication#1{\long\gdef\@featuredapplication{#1}}
\def\@keycontribution{}
\newcommand{\keycontribution}[1]{\gdef\@keycontribution{#1}}
\def\@issuenum{0}
\newcommand{\issuenum}[1]{\gdef\@issuenum{\cutdigits{#1}}}
\def\@firstnote{}
\newcommand{\firstnote}[1]{\gdef\@firstnote{#1}}
\def\@secondnote{}
\newcommand{\secondnote}[1]{\gdef\@secondnote{#1}}%
\def\@thirdnote{}
\newcommand{\thirdnote}[1]{\gdef\@thirdnote{#1}}%
\def\@fourthnote{}
\newcommand{\fourthnote}[1]{\gdef\@fourthnote{#1}}%
\def\@fifthnote{}
\newcommand{\fifthnote}[1]{\gdef\@fifthnote{#1}}%
\def\@sixthnote{}
\newcommand{\sixthnote}[1]{\gdef\@sixthnote{#1}}%
\def\@seventhnote{}
\newcommand{\seventhnote}[1]{\gdef\@seventhnote{#1}}%
\def\@eighthnotes{}
\newcommand{\eighthnotes}[1]{\gdef\@eighthnotes{#1}}%
\def\@ninethnote{}
\newcommand{\ninethnote}[1]{\gdef\@ninethnote{#1}}%
\def\@tenthnote{}
\newcommand{\tenthnote}[1]{\gdef\@tenthnote{#1}}%
\def\@eleventhnote{}
\newcommand{\eleventhnote}[1]{\gdef\@eleventhnote{#1}}%
\def\@simplesumm{}
\newcommand{\simplesumm}[1]{\gdef\@simplesumm{#1}}
\newcommand{\articlenumber}[1]{
	\ifthenelse{\equal{\@journal}{molbank}}{
		\gdef\@articlenumber{#1}%
		}{
		\gdef\@articlenumber{\cutdigits{#1}}%
		}
	}

\def\@externalbibliography{}
\newcommand{\externalbibliography}[1]{\gdef\@externalbibliography{#1}}
\def\@reftitle{}
\newcommand{\reftitle}[1]{\gdef\@reftitle{#1}}
\def\@longauthorlist{}
\newcommand{\longauthorlist}[1]{\gdef\@longauthorlist{#1}}
\def\@encyclopediadef{}
\newcommand{\encyclopediadef}[1]{\gdef\@encyclopediadef{#1}}
\def\@addhighlights{}
\newcommand{\addhighlights}[1]{\gdef\@addhighlights{#1}}
\let\mdpi@addhighlights@cmd\addhighlights
%% \addhighlights{body} (incl. \minisec). Legacy: {yes}+\renewcommand.
\newcommand{\mdpi@print@highlights}{%
  \ifx\@addhighlights\@empty
  \else
    \ifx\addhighlights\mdpi@addhighlights@cmd
      \par\noindent\textbf{Highlights}\par
      \nobreak
      \vspace{8pt}%
      \everypar{{\setbox\z@\lastbox}\everypar{}}%
      \@addhighlights
    \else
      \noindent\textbf{Highlights\vspace{-6pt}\\}%
      \addhighlights
    \fi
    \par
    \@nobreakfalse
    \vspace{12pt}%
  \fi
}
\newcommand\minisec[1]{%
  \if@noskipsec \leavevmode \fi
  \par
  \vspace{3pt}%
  \@afterindentfalse
  \if@nobreak
    \everypar{}%
  \else
    \addpenalty\@secpenalty
  \fi
  {\parindent \z@
   \setlength{\parfillskip}{\z@ plus 1fil}%
    \raggedright\normalfont\bfseries\nobreak
    \nobreak\interlinepenalty \@M \leavevmode #1\par\nobreak
  }\nobreak
  \@afterheading
}
\def\@CorrStatement{}
\newcommand{\CorrStatement}[1]{\gdef\@CorrStatement{#1}}
\newcommand{\textcorrstatement}{\textbf{Correction Statement:} This article has been republished with a minor change. The change does not affect the scientific content of the article and further details are available within the backmatter of the website version of this article.}
\def\@IsAssociation{}
\newcommand{\IsAssociation}[1]{\gdef\@IsAssociation{#1}}

%% ORCID
\newcommand{\orcidicon}{\includegraphics[width=0.32cm]{Definitions/logo-orcid.pdf}}
\foreach \x in {A, ..., Z}{%
	\edef\mdpi@orcid@def{%
		\noexpand\href{https://orcid.org/\noexpand\csname orcidauthor\x\noexpand\endcsname}{\noexpand\orcidicon}%
	}%
	\expandafter\gdef\csname orcid\x\expandafter\endcsname\expandafter{\mdpi@orcid@def}%
	\edef\mdpi@orcid@def{%
		\noexpand\href{https://orcid.org/\noexpand\csname orcidauthorA\x\noexpand\endcsname}{\noexpand\orcidicon}%
	}%
	\expandafter\gdef\csname orcidA\x\expandafter\endcsname\expandafter{\mdpi@orcid@def}%
}
\newcommand{\neworcid}[2]{\expandafter\gdef\csname mdpi@orcid@#1\endcsname{#2}}
\newcommand{\useorcid}[1]{\href{https://orcid.org/\csname mdpi@orcid@#1\endcsname}{\orcidicon}}

%%%% Journal name for the header
\newcommand{\journalname}{\@journalshort}

%%%% Header and footer on first page
%% The plain page style needs to be redefined because with \maketitle in the article class, LaTeX applies the the plain page style automatically to the first page.
\ifthenelse{\equal{\@journal}{preprints} %
		\OR \equal{\@journal}{preprintschicago}
		\OR \equal{\@journal}{preprintsapa}
		\OR \equal{\@arttype}{Book}
		\OR \equal{\@arttype}{Monograph}}{%
	\fancypagestyle{plain}{%
		\fancyhf{}
		\isPreprints{}{%
        		\fancyfoot[C]{\footnotesize\thepage}
        		}%
		}%
	}{%
	\ifthenelse{\equal{\@arttype}{Supfile}}{
		% page header and footer styles for supplementary files
		\fancypagestyle{plain}{
			\fancyhf{}
			\fancyhead[R]{
				\footnotesize %
				S\thepage{} of S\pageref*{LastPage}%
				\\\rule{\fulllength}{0.4pt}%
				}%
			\fancyhead[L]{
				\footnotesize %
				\ifthenelse{\equal{\@status}{submit}}{%
					Version {\@ \today} submitted to {\em \journalname}%
					}{%
					{\em \journalname} %
					{\bfseries \@pubyear}, %
					{\em \@pubvolume}, %
					\ifthenelse{\equal{\@continuouspages}{\@empty}}{%
						\@articlenumber%
						}{%
						S\@firstpage\ifnumcomp{\getpagerefnumber{LastPage}}{=}{\@firstpage}{}{--S\pageref*{LastPage}}%
						}%
					. {\url{https://doi.org/\@doinum}}%
					}%
					\\\vspace{-2pt}\rule{\fulllength}{0.4pt}%
				}%
			}%
		}{
		\fancypagestyle{plain}{
		\renewcommand{\footrulewidth}{0.4pt}
			\fancyhead{\null\vspace{8pt}}
			\fancyfoot[L]{
			\fontsize{8}{8}\selectfont
			\ifthenelse{\equal{\@status}{submit}}{%
				Version {\@ \today} submitted to {\em \journalname}%
				}{%
				{\em\journalname\ }{\bfseries\@pubyear}, {\em \@pubvolume}, %
				\ifthenelse{\equal{\@continuouspages}{\@empty}}{%
					\@articlenumber %
					}{%
					\@firstpage\ifnumcomp{\getpagerefnumber{LastPage}}{=}{\@firstpage}{}{--\pageref*{LastPage}} %
					}%
				}%
			}
			\fancyfoot[R]{
			\fontsize{8}{8}\selectfont
			{%
			}{\url{https://doi.org/\@doinum}}}%
		}
	}
}

%%%% Maketitle part 1: Logo, Arttype, Title, Author
\renewcommand{\@maketitle}{
	\isBookContribution{% for books we have no logos, article type and narrow column
            }{% for journals and preprints we have logos, article type and narrow column
		\ifthenelse{\equal{\@leftcolumnsplit}{\@empty}}{% Default option for the left column
			\marginnote[\contentleftcolumn]{}[\MyLen] % Bottom aligned
			}{%
		}
		\isPreprints{\vspace{0.92cm}}{%
		\begin{adjustwidth}{-\extralength}{}
		}
	}
	\begin{flushleft}
	\ifthenelse{\equal{\@arttype}{Supfile}}{%
		\fontsize{18}{18}\selectfont
		\raggedright
		\hyphenpenalty=10000
		\tolerance=1000
		\noindent\textbf{Supplementary Materials: \@Title}%
		\par
		\vspace{12pt}
		\fontsize{10}{10}\selectfont
		\noindent\boldmath\bfseries{\@Author}
		}{%
		\isBookContribution{}{%
			\vspace*{-1.75cm}
		}
		{%0
		\ifthenelse{\equal{\@journal}{preprints}
		\OR \equal{\@journal}{preprintschicago}
		\OR \equal{\@journal}{preprintsapa}
			\OR \equal{\@arttype}{Book}
			\OR \equal{\@arttype}{Monograph}}{}{
				\vspace{-2pt}%
				\ifthenelse{\equal{\@status}{submit}}{%	
				\vspace{5pt}%
					\hfill \href{https://www.mdpi.com}{%
					\includegraphics[height=1cm]{Definitions/logo-mdpi.eps}}%
					}{
					\href{https://www.mdpi.com/journal/\@journal}{
					\includegraphics[height=1.2cm]{Definitions/\@journal-logo.eps}}%
					\hfill
					\ifthenelse{\equal{\@IsAssociation}{\@empty} \OR \isundefined{\@IsAssociation}}{%
					\ifthenelse{\equal{\@journal}{ijom}}{%
						\href{https://www.mdpi.com}{\includegraphics[height=1cm]{Definitions/logo-mdpi-ijom.eps}}
						}{
					\ifthenelse{\equal{\@journal}{siuj}}{%
						\href{https://www.mdpi.com}{\includegraphics[height=1cm]{Definitions/logo-mdpi-siuj.eps}}
						}{
						\ifthenelse{\equal{\@journal}{scipharm}}{%
							\href{https://www.mdpi.com}{\includegraphics[height=1cm]{Definitions/logo-mdpi-scipharm.eps}}%
						}{%
							\href{https://www.mdpi.com}{\includegraphics[height=1cm]{Definitions/logo-mdpi.eps}}%
							}			
				                 }%				
				            }%				
				        }{	
				\href{https://www.mdpi.com}{\includegraphics[height=1cm]{Definitions/logo-mdpi-\@journal.eps}}%	
				      }%		
			      }%	
				\par
				\rule{\fulllength}{0.4pt}%
			}%
		\par
		}%0
		{%1
    		\vspace{14pt}
    		\fontsize{10}{10}\selectfont
		\isBookContribution{}{%
			\textit{\@arttype}%
			}%	
 	   	\par
    		}%1
    		{%2
  	  	\fontsize{18}{18}\selectfont
		\hyphenpenalty=10000
		\tolerance=1000
   	 	\isMonograph{}{%
   	 	       \boldmath\bfseries{\@Title}%
		       }%
   	 	\par
   	 	\vspace{12pt}
   	 	}%2
		\ifthenelse{\equal{\@longauthorlist}{\@empty}}{%
			}{%
			\end{flushleft}%
		\isPreprints{}{%
			\end{adjustwidth}%
			}
			\vspace{-2.5pt}
		}
   		{%3
		\hyphenpenalty=10000
		\tolerance=1000
   	 	\isMonograph{}{%
    		\boldmath\bfseries{\@Author}
             \ifthenelse{\equal{\@arttype}{Book}}{\vspace{-12pt}}{}
		       }%    		     
    		\par
		\vspace{12pt}
    		}%3
		}%
	\ifthenelse{\equal{\@longauthorlist}{\@empty}}{%
		\end{flushleft}%
		}{%
	}%
	\isBookContribution{}{%
		\ifthenelse{\equal{\@longauthorlist}{\@empty}}{%
		\isPreprints{}{%
			\end{adjustwidth}%
			}
			}{%
		}
	}
		\ifthenelse{\equal{\@leftcolumnsplit}{\@empty}}{% Left column split
			}{
			\marginnote[\contentleftcolumn]{}% Alignment with the affiliations
		}
	 \isMonograph{\vspace{-2cm}}{}	
	}

%%% Left column on first page (= "left column" = "leftcol")

% Definite font size for the narrow column
\newcommand{\leftcolFont}{%
	\fontsize{7pt}{12pt}\selectfont
	\baselineskip=12pt
	\raggedright
	\parindent=0pt
	\parskip=2pt
	\hyphenpenalty=10000
	\tolerance=1000
}

% Part 1: Update logo
\newcommand{\leftcolumnUpdatelogo}
 {%
   \ifthenelse
     {\equal{\@status}{submit}}
     {}
     {%
       \href
         {https://crossmark.crossref.org/dialog?doi=\@doinum&domain=pdf&date_stamp=\the\year-\mdpi@mintwodigits{\the\month}-\mdpi@mintwodigits{\the\day}}
         {\includegraphics[height=.6cm]{Definitions/logo-updates}}%
     }%
 }

%% Part 2: Academic editor(s)
\ExplSyntaxOn
\newcommand{\leftcolExternalEditor}
  {
    \tl_if_empty:NF\@externaleditor
    {
       \tl_if_in:NnTF \@externaleditor{~and~}
         {Academic~Editors:~\@externaleditor}
         {Academic~Editor:~\@externaleditor}
       %\@externaleditor % For urgent situation, you can release this command and comment out the three lines before
     }%
  }
\ExplSyntaxOff

% Part 3: Dates
\newcommand\mdpi@datesblock@short{Published: \@datepublished}
\newcommand\mdpi@datesblock@long
 {%
  Received: \@datereceived\\
         \ifthenelse
          {\equal{\@daterevised}{\@empty}}
          {}
          {Revised: \@daterevised\\}%
          Accepted: \@dateaccepted\\
          Published: \@datepublished
         \ifthenelse
          {\equal{\@datecorrected}{\@empty}}
          {}
          {\\ Corrected: \@datecorrected}%
        \ifthenelse
          {\equal{\@dateretracted}{\@empty}}
          {}
          {\\ Retracted: \@dateretracted}%
 }

\newcommand{\leftcolDates}{%
	\isPreprints{}{\csname mdpi@datesblock@\@journaldatesblock\endcsname}%
}

% Part 4: Correction statement
\newcommand{\leftcolumnCorrstatement}
 {%
   \isPreprints
    {}
    {%
      \ifthenelse
        {\equal{\@CorrStatement}{yes}}
        {\textcorrstatement}
        {}%
    }%
 }

% Part 5: Copyright
\newcommand{\leftcolumnCright}{%
	\isPreprints{}{\cright}%
}

% Content of the left column. The marginnote with this content will be placed it at the very top of the first page to have a fixed reference point
\newcommand{\contentleftcolumn}
  {%
    \leftcolFont
    \isPreprints
      {}
      {%
        \ifthenelse
         {\equal{\@status}{submit}}
         {\rule{0pt}{0.6cm}\par}
         {\leftcolumnUpdatelogo\par}%     % %1
        \leftcolExternalEditor\par        % %2
        \leftcolDates\par                 % %3
        \leftcolumnCorrstatement\par      % %4
        \leftcolumnCright\par             % %5
     }
}

% Placing on the left column
\newlength{\MyLen} % For length of the left column content
\newsavebox{\MyBox} % A box is needed to measure the length (= height) of the left column content

\newcommand{\calculateMyLen}{%
	\savebox{\MyBox}{%
		\parbox{\leftcolumnlength}{\contentleftcolumn}%
	}%
	\setlength{\MyLen}{\dimexpr\textheight-\dp\MyBox-\ht\MyBox-1.1pt\relax}%
}

% Left column split options for long titles/author lists
% Make new command for deciding for the split option
\def\@leftcolumnsplit{}
\newcommand{\leftcolumnsplit}[1]{\gdef\@leftcolumnsplit{#1}}

% Split option 1	
\newcommand{\OptionOneA}{%
    \leftcolFont
    \isPreprints
      {}
      {%
        \ifthenelse
         {\equal{\@status}{submit}}
         {\rule{0pt}{0.6cm}\par}
         {\leftcolumnUpdatelogo\par}% 1
        \leftcolExternalEditor\par% 2
        \leftcolDates% 3
      }%
}

\newcommand{\OptionOneB}{%
        \leftcolFont
	\leftcolumnCorrstatement\par% 4
	\leftcolumnCright% 5
}

% Split option 2	
\newcommand{\OptionTwoA}{%
    \leftcolFont
    \isPreprints
      {}
      {%
        \ifthenelse
         {\equal{\@status}{submit}}
         {\rule{0pt}{0.6cm}\par}
         {\leftcolumnUpdatelogo\par}% 1
        \leftcolExternalEditor% 2
      }%
}

\newcommand{\OptionTwoB}{%
        \leftcolFont
	\leftcolDates\par% 3
	\leftcolumnCorrstatement\par% 4
	\leftcolumnCright% 5
}

% Split option 3
\newcommand{\OptionThreeA}{%
    \leftcolFont
    \isPreprints
      {}
      {%
        \ifthenelse
         {\equal{\@status}{submit}}
         {\rule{0pt}{0.6cm}\par}
         {\leftcolumnUpdatelogo\par}% 1
      }%
}

\newcommand{\OptionThreeB}{%
        \leftcolFont
	\leftcolExternalEditor\par% 2
	\leftcolDates\par% 3
	\leftcolumnCorrstatement\par% 4
	\leftcolumnCright% 5
}

%%%% Maketitle part 2
\newcommand{\maketitlen}{%
	\isBookContribution{\vspace{12pt}}{%
	\begin{flushleft}
	\begin{spacing}{1.35}
	\hyphenpenalty=10000
	\tolerance=1000
	\fontsize{8}{8}\selectfont
	{%
	\ifthenelse{\equal{\firstargument}{1}}{}{%
	\hang}\@address
	\par
	}%
	\ifthenelse{\equal{\firstargument}{1}}{%
	  \renewcommand{\dist}{\dimexpr\mdpi@len@dist-\mdpi@len@distshift\relax}%
	}{}%
	{%
	\ifthenelse{\equal{\@authornum}{author}}{}{%
	\ifthenelse{\equal{\@corres}{\@empty}}{}{%
	\hang\textbf{*} \tabto{\dist} \@corres}
	\par
	}
	}%
	{%
	\ifthenelse{\equal{\@conference}{\@empty}}{}{%
	\hang$^{\dagger}$ \tabto{\dist} This paper is an extended version of our paper published in\space \@conference.}
	\par
	}%
	{%
	\ifthenelse{\equal{\@firstnote}{\@empty}}{}{%
	\hang\ifthenelse{\equal{\@conference}{\@empty}}{$^\dagger$}{$^\ddagger$} \tabto{\dist} \@firstnote}	
	\par
	}%
	{%
	\ifthenelse{\equal{\@secondnote}{\@empty}}{}{%
	\hang \ifthenelse{\equal{\@conference}{\@empty}}{$^{\ddagger}$}{$^{\S}$} \tabto{\dist} \@secondnote}
	\par
	}%
	{%
	\ifthenelse{\equal{\@thirdnote}{\@empty}}{}{%
	\hang \ifthenelse{\equal{\@conference}{\@empty}}{$^{\S}$}{$^{\|}$} \tabto{\dist} \@thirdnote}
	\par
	}%
	{%
	\ifthenelse{\equal{\@fourthnote}{\@empty}}{}{%
	\hang \ifthenelse{\equal{\@conference}{\@empty}}{$^{\|}$}{$^\P$} \tabto{\dist} \@fourthnote}
	\par
	}%
	{%
	\ifthenelse{\equal{\@fifthnote}{\@empty}}{}{%
	\hang \ifthenelse{\equal{\@conference}{\@empty}}{$^{\P}$}{**} \tabto{\dist} \@fifthnote}
	\par
	}%
	{%
	\ifthenelse{\equal{\@sixthnote}{\@empty}}{}{%
	\hang \ifthenelse{\equal{\@conference}{\@empty}}{**}{$^{\dagger\dagger}$} \tabto{\dist} \@sixthnote}
	\par
	}%
	{%
	\ifthenelse{\equal{\@seventhnote}{\@empty}}{}{%
	\hang \ifthenelse{\equal{\@conference}{\@empty}}{$^{\dagger\dagger}$}{$^{\ddagger\ddagger}$} \tabto{\dist} \@seventhnote}
	\par
	}%
	{%
	\ifthenelse{\equal{\@eighthnotes}{\@empty}}{}{%
	\hang \ifthenelse{\equal{\@conference}{\@empty}}{$^{\ddagger\ddagger}$}{$^{\S\S}$} \tabto{\dist} \@eighthnotes}
	\par
	}%
	{%
	\ifthenelse{\equal{\@ninethnote}{\@empty}}{}{%
	\hang \ifthenelse{\equal{\@conference}{\@empty}}{$^{\S\S}$}{$^{\|\|}$} \tabto{\dist} \@ninethnote}
	\par
	}%
	{%
	\ifthenelse{\equal{\@tenthnote}{\@empty}}{}{%
	\hang \ifthenelse{\equal{\@conference}{\@empty}}{$^{\|\|}$}{$^{\P\P}$} \tabto{\dist} \@tenthnote}
	\par
	}%
	{%
	\ifthenelse{\equal{\@eleventhnote}{\@empty}}{}{%
	\hang \ifthenelse{\equal{\@conference}{\@empty}}{$^{\P\P}$}{***} \tabto{\dist} \@eleventhnote}
	\par
	}%
	{%
	\ifthenelse{\equal{\@LSID}{\@empty}}{}{%
	\vskip12pt \@LSID}
	\par
	}%
	\end{spacing}
	\end{flushleft}
}
}

%%%% Abstract, keywords, journal data, PACS, MSC, JEL
\ExplSyntaxOn
\newcommand{\mdpi@abstractnotes@displayaux}[4]
 {
  \tl_if_empty:NF#4
   {
    \noindent\textbf{#1\vspace{#2}\\}#3
    \vspace{12pt}
    \par
   }
 }
\newcommand{\mdpi@abstractnotes@runin}[2]
 {
  \tl_if_empty:NF#2
   {
    \noindent\textbf{#1:\space}#2
    \vspace{12pt}
    \par
   }
 }
\ExplSyntaxOff
%% 2-arg (Lua): {title}{content}. 3-arg (legacy): {title}{6pt}{content}.
\newcommand{\mdpi@abstractnotes@display}[2]{%
  \@ifnextchar\bgroup
    {\mdpi@abstractnotes@display@iii{#1}{#2}}%
    {\mdpi@abstractnotes@display@ii{#1}{#2}}%
}
\newcommand{\mdpi@abstractnotes@display@iii}[3]{%
  \mdpi@abstractnotes@displayaux{#1}{#2}{#3}{#3}%
}
\newcommand{\mdpi@abstractnotes@display@ii}[2]{%
  \def\mdpi@absnotes@title{#1}%
  \def\mdpi@absnotes@hlt{Highlights}%
  \ifx\mdpi@absnotes@title\mdpi@absnotes@hlt
    \mdpi@print@highlights
  \else
    \mdpi@abstractnotes@displayaux{#1}{6pt}{#2}{#2}%
  \fi
}

\newcommand{\abstractkeywords}{
\isMonograph{}{\vspace{-8pt}
	\mdpi@abstractnotes@display{Highlights}{\@addhighlights}
	\mdpi@abstractnotes@display{Featured Application}{6pt}{\@featuredapplication}
	\mdpi@abstractnotes@display{Simple Summary}{6pt}{\@simplesumm}
	\mdpi@abstractnotes@display{Abstract}{6pt}{\@abstract}
	\mdpi@abstractnotes@display{Definition}{6pt}{\@encyclopediadef}
	\mdpi@abstractnotes@runin{Dataset}{\@dataset}
	\mdpi@abstractnotes@runin{Dataset License}{\@datasetlicense}
	\mdpi@abstractnotes@runin{Keywords}{\@keyword}
	\mdpi@abstractnotes@runin{Key Contribution}{\@keycontribution}
	\mdpi@abstractnotes@runin{PACS}{\@pacs}
	\mdpi@abstractnotes@runin{MSC}{\@msc}
	\mdpi@abstractnotes@runin{JEL Classification}{\@jel}
	\vspace{4pt}
	\isBookContribution{}{\hrule}
	\vspace{12pt}
	\normalsize
}
} % For Monograph, remove front part

%%%% Print maketitle and abstractkeywords
\ifdefined\IfFormatAtLeastTF
	\IfFormatAtLeastTF{2022-06-01}
		{\AddToHook{begindocument/end}{\calculateMyLen}}
		{\AtBeginDocument{\calculateMyLen}}
\else
	\AtBeginDocument{\calculateMyLen}
\fi
\ifthenelse{\equal{\@arttype}{Supfile}}{
	\AfterEndPreamble{
		\maketitle
		\let\maketitle\relax
		\ifthenelse{\equal{\@status}{submit}}{\linenumbers}{}
		}%
	}{
	\AfterEndPreamble{
		\maketitle
		\let\maketitle\relax
		\maketitlen
		\let\maketitlen\relax
		\ifthenelse{\equal{\@status}{submit}}{\linenumbers}{}
		\abstractkeywords
	}%
}
	
\AtBeginDocument{
	\DeclareSymbolFont{AMSb}{U}{msb}{m}{n}
	\DeclareSymbolFontAlphabet{\mathbb}{AMSb}
	\cleverefDefinitions
      %%%% URL
      \RequirePackage{url}
      \urlstyle{same}
     % Line breaks in URL
     \def\UrlDigits{\do\1\do\2\do\3\do\4\do\5\do\6\do\7\do\8\do\9\do\0}
     \g@addto@macro{\UrlBreaks}{\UrlOrds}
     \g@addto@macro{\UrlBreaks}{\UrlDigits}
     % Set bibitem space
     \setlength{\bibsep}{0em}
}

%%%% Font size in Tables and watermark in arttype retraction
\AtEndPreamble{
	\def\@tablesize{}
	\newcommand{\tablesize}[1]{\gdef\@tablesize{#1}}
	\let\oldtabularx\tabularx
	\renewcommand{\tabularx}{\ifthenelse{\equal{\@tablesize}{\@empty}}{}{\@tablesize}\oldtabularx}
	\printretraction
}

%%%% Table of contents
\renewcommand{\cfttoctitlefont}{\normalfont\fontsize{12}{12}\selectfont\bfseries}
\setlength{\cftaftertoctitleskip}{3pt}
\isMonograph{\setlength{\cftaftertoctitleskip}{8pt}}{}
\newif\ifmdpi@tocfirstsec
\AtBeginDocument{%
	\preto\tableofcontents{\global\mdpi@tocfirstsectrue}%
	\let\mdpi@orig@l@section\l@section
	\renewcommand*\l@section[2]{%
		\ifmdpi@tocfirstsec
			\global\mdpi@tocfirstsecfalse
			\begingroup
				\cftbeforesecskip\z@
				\mdpi@orig@l@section{#1}{#2}%
			\endgroup
		\else
			\mdpi@orig@l@section{#1}{#2}%
		\fi
	}%
}
\renewcommand{\cftsecleader}{\cftdotfill{\cftdotsep}} % Dots between section title and page number
\renewcommand{\numberline}[1]{#1.~\space} % Increase space between number and title

%%%% Section headings
\setcounter{secnumdepth}{4} % Default: 3 in the article class. To get paragraphs numbered and counted, increase the default value of secnumdepth to 4

\isMonograph{%
	\titleformat {\section} [block] {\raggedright \fontsize{18}{18}\selectfont\bfseries} {\thesection.\space} {0pt} {}
	\titlespacing {\section} {0pt} {12pt} {8pt}
	}{
	\titleformat {\section} [block] {\raggedright \fontsize{12}{12}\selectfont\bfseries} {\thesection.\space} {0pt} {}
	\titlespacing {\section} {0pt} {12pt} {3pt}
}

\titleformat {\subsection} [block] {\raggedright \fontsize{10}{10}\selectfont\itshape} {\thesubsection.\space} {0pt} {}
\titlespacing {\subsection} {0pt} {12pt} {3pt}

\titleformat {\subsubsection} [block] {\raggedright \fontsize{10}{10}\selectfont} {\thesubsubsection.\space} {0pt} {}
\titlespacing {\subsubsection} {0pt} {12pt} {3pt}

\titleformat {\paragraph} [block] {\raggedright \fontsize{10}{10}\selectfont} {} {0pt} {}
\titlespacing {\paragraph} {0pt} {12pt} {3pt}

%%%% Special section title style for back matter
\newcommand{\supplementary}[1]{%
\par\vspace{6pt}\noindent{\fontsize{9}{11.5}\selectfont\textbf{Supplementary Materials:} {#1}\par}}

\newcommand{\authorcontributions}[1]{%
\vspace{6pt}\noindent{\fontsize{9}{11.2}\selectfont\textbf{Author Contributions:} {#1}\par}}

\newcommand{\funding}[1]{%
\vspace{6pt}\noindent{\fontsize{9}{11.2}\selectfont\textbf{Funding:} {#1}\par}}

\newcommand{\institutionalreview}[1]{%
\vspace{6pt}\noindent{\fontsize{9}{11.2}\selectfont\textbf{Institutional Review Board Statement:} {#1}\par}}

\newcommand{\informedconsent}[1]{%
\vspace{6pt}\noindent{\fontsize{9}{11.2}\selectfont\textbf{Informed Consent Statement:} {#1}\par}}

\newcommand{\dataavailability}[1]{%
\vspace{6pt}\noindent{\fontsize{9}{11.2}\selectfont\textbf{Data Availability Statement:} {#1}\par}}

\newcommand{\durcstatement}[1]{% For journal Drones
\vspace{6pt}\noindent{\fontsize{9}{11.2}\selectfont\textbf{DURC Statement:} {#1}\par}}

\newcommand{\publicinvolvement}[1]{% For journal Nursing Reports
\vspace{6pt}\noindent{\fontsize{9}{11.2}\selectfont\textbf{Public Involvement Statement:} {#1}\par}}

\newcommand{\guidelinesstandards}[1]{% For journal Nursing Reports
\vspace{6pt}\noindent{\fontsize{9}{11.2}\selectfont\textbf{Guidelines and Standards Statement:} {#1}\par}}

\newcommand{\acknowledgments}[1]{%
\vspace{6pt}\noindent{\fontsize{9}{11.2}\selectfont\textbf{Acknowledgments:} {#1}\par}}

\newcommand{\conflictsofinterest}[1]{%
\vspace{6pt}\noindent{\fontsize{9}{11.2}\selectfont\textbf{Conflicts of Interest:} {#1}\par}}

\newcommand{\entrylink}[1]{% For journal Encyclopedia
\vspace{6pt}\noindent{\fontsize{9}{11.2}\selectfont\textbf{Entry Link:} {#1}\par}}

\newcommand{\useofartificialintelligence}[1]{% For journal Nursing Reports
\vspace{6pt}\noindent{\fontsize{9}{11.2}\selectfont\textbf{Use of Artificial Intelligence:} {#1}\par}}

\newcommand{\reviewreports}[1]{%
\vspace{6pt}\noindent{\fontsize{9}{11.2}\selectfont\textbf{Review Reports:} {#1}\par}}

\newcommand{\abbreviations}[2]{\vspace{12pt}\noindent{\fontsize{12}{12}\selectfont\textbf{#1}}{%
\par\vspace{3pt}\hspace{-0.75cm}{\fontsize{9}{11.2}\selectfont #2}\par}}

% Standby command for adding paragraph in back matter part
\newcommand{\specialsection}[2]{%
\vspace{12pt}\noindent{\selectfont\textbf{#1}\par\vspace{6pt}\noindent {\fontsize{9}{9}\selectfont #2}\par}}

% Author biography: \bio[foto]{Firstname Lastname}{text}
% Name is required (bold). No-photo: no first-line indent.
\NewDocumentCommand{\bio}{O{} m +m}{%
  \par\vspace{6pt}%
  \if\relax\detokenize{#1}\relax
    {\fontsize{9}{11.2}\selectfont
     \noindent \textbf{#2}~#3\par}%
  \else
    \noindent
    \begin{minipage}[t]{3.5cm}%
      \vspace{0pt}%
      \includegraphics[width=3.5cm,height=5.3cm,keepaspectratio,clip]{#1}%
    \end{minipage}%
    \hspace{1.1cm}%
    \begin{minipage}[t]{\dimexpr\linewidth-3.5cm-1.1cm\relax}%
      \vspace{0pt}%
      \fontsize{9}{11.2}\selectfont \textbf{#2}~#3
    \end{minipage}%
    \par
  \fi
  \vspace{6pt}%
}

% List of contributions: \listofcontributions{text} or \listofcontributions[title]{text}.
\NewDocumentCommand{\listofcontributions}{O{List of Contributions} +m}{%
  \par\vspace{6pt}%
  \begingroup
  \fontsize{9}{11.2}\selectfont
  \noindent\textbf{#1}\par#2%
  \unskip\par
  \endgroup
}
\let\listofcontribution\listofcontributions

% Use for special paragraph requirement in back matter
\newcommand{\backnotes}[2]{%
\vspace{6pt}\noindent{\fontsize{9}{11.2}\selectfont\textbf{#1:} {#2}\par}}

%%%%% Defines the appendix
\def\@appendixtitles{}
\newcommand{\appendixtitles}[1]{\gdef\@appendixtitles{#1}}
\newcommand{\mdpi@appendix@printtitle}[1]{%
	\@ifundefined{ifttl@label}{%
		\ifblank{#1}{}{.~#1}%
	}{%
		\ifttl@label
			\ifblank{#1}{}{.~#1}%
		\else
			#1%
		\fi
	}%
}
\newcommand{\mdpi@appendix@makefull}[1]{%
	\protected@edef\mdpi@app@label{\appendixname\space\csname the#1\endcsname}%
	\expandafter\mdpi@appendix@makefull@i\expandafter{\ttl@savetitle}%
}
\def\mdpi@appendix@makefull@i#1{%
	\ifblank{#1}{%
		\let\mdpi@app@full\mdpi@app@label
	}{%
		\protected@edef\mdpi@app@full{\mdpi@app@label. \unexpanded{#1}}%
	}%
}
\newcommand{\mdpi@appendix@tocline}[2]{%
	\mdpi@appendix@makefull{#1}%
	\addcontentsline{toc}{#1}{\mdpi@app@full}%
	\nobreak
}

\def\@appendixsections{}
\newcommand{\appendixsections}[1]{\gdef\@appendixsections{#1}}

\def\@appendixstart{}
\newcommand{\appendixstart}[1]{\gdef\@appendixstart{#1}}

\renewcommand{\appendixstart}{%
\setcounter{section}{0}%
\setcounter{subsection}{0}%
\setcounter{subsubsection}{0}%
\setcounter{figure}{0}
\setcounter{table}{0}
\setcounter{scheme}{0}
\setcounter{chart}{0}
\setcounter{boxenv}{0}
\setcounter{equation}{0}
\setcounter{theorem}{0}
\setcounter{lemma}{0}
\setcounter{corollary}{0}
\setcounter{proposition}{0} 
\setcounter{characterization}{0} 
\setcounter{property}{0} 
\setcounter{problem}{0} 
\setcounter{example}{0}
\setcounter{remark}{0} 
\setcounter{definition}{0} 
\setcounter{hypothesis}{0}
\setcounter{notation}{0}
\setcounter{algorithm}{0}
\setcounter{graph}{0}
\setcounter{listing}{0}
\ifcsname c@lstlisting\endcsname
  \setcounter{lstlisting}{0}%
\fi
\crefalias{section}{appendix}%
\crefalias{subsection}{appendix}%
\crefalias{subsubsection}{appendix}%
}

\renewcommand{\appendix}{%
\mdpiappendixtrue
%
\gdef\thesection{\AlphAlph{\value{section}}}%
\gdef\thesubsection{\AlphAlph{\value{section}}.\@arabic\c@subsection}%

\titleformat {\section} [block] {\raggedright\bfseries\fontsize{12}{12}\selectfont} {\fontsize{12}{12}\selectfont\bfseries\appendixname~\thesection} {0pt} {\mdpi@appendix@printtitle}
\titlespacing {\section} {0pt} {12pt} {3pt}
%
\titleformat {\subsection} [block] {\raggedright\itshape} {\appendixname~\thesubsection} {0pt} {\mdpi@appendix@printtitle}
\titlespacing {\subsection} {0pt} {12pt} {3pt}
%
\titleformat {\subsubsection} [block] {\raggedright\selectfont} {\appendixname~\thesubsubsection} {0pt} {\mdpi@appendix@printtitle}
\titlespacing {\subsubsection} {0pt} {12pt} {3pt}
%
\@ifundefined{ttl@addcontentsline}{}{%
	\@ifundefined{mdpi@ttl@addcontentsline@orig}{\let\mdpi@ttl@addcontentsline@orig\ttl@addcontentsline}{}%
	\let\ttl@addcontentsline\mdpi@appendix@tocline
}
%
\gdef\thesection{\AlphAlph{\value{section}}}% for hyperref
\gdef\thesubsection{\AlphAlph{\value{section}}.\@arabic\c@subsection}% for hyperref
\csname appendixmore\endcsname
\renewcommand{\thefigure}{A\arabic{figure}}
\renewcommand{\thetable}{A\arabic{table}}
\renewcommand{\thescheme}{A\arabic{scheme}}
\renewcommand{\thechart}{A\arabic{chart}}
\renewcommand{\theboxenv}{A\arabic{boxenv}}
\renewcommand{\theequation}{A\arabic{equation}}
\renewcommand{\thetheorem}{A\arabic{theorem}}
\renewcommand{\thelemma}{A\arabic{lemma}}
\renewcommand{\thecorollary}{A\arabic{corollary}}
\renewcommand{\theproposition}{A\arabic{proposition}} 
\renewcommand{\thecharacterization}{A\arabic{characterization}}
\renewcommand{\theproperty}{A\arabic{property}}
\renewcommand{\theproblem}{A\arabic{problem}}
\renewcommand{\theexample}{A\arabic{example}}
\renewcommand{\theremark}{A\arabic{remark}}
\renewcommand{\thedefinition}{A\arabic{definition}}
\renewcommand{\thehypothesis}{A\arabic{hypothesis}}
\renewcommand{\thenotation}{A\arabic{notation}}
\renewcommand{\thealgorithm}{A\arabic{algorithm}}
\renewcommand{\thegraph}{A\arabic{graph}}
\renewcommand{\thelisting}{A\arabic{listing}}
\ifcsname theHlisting\endcsname
  \renewcommand{\theHlisting}{A\arabic{listing}}%
\fi
\ifcsname thelstlisting\endcsname
  \renewcommand{\thelstlisting}{\thelisting}%
\fi
\ifcsname theHlstlisting\endcsname
  \renewcommand{\theHlstlisting}{\theHlisting}%
\fi
}

%%%% Dimensions
%% Width of left column = marginparwidth
\newlength{\leftcolumnlength}
\setlength{\leftcolumnlength}{4.1cm}

%% Width of left column plus marginsep
\newlength{\extralength}
\setlength{\extralength}{4.61cm} % = 0.51 cm + 4.1 cm (= marginparwidth + marginparsep)

%% Width of the page minus the margins
\newlength{\fulllength}
\setlength{\fulllength}{21 cm - 1.27 cm - 1.27 cm}

%%%% Layout
\isPreprints{%
	\RequirePackage[left=2.7cm,
				right=2.7cm,
				top=1.35cm,
				bottom=1.08cm,
				includehead,
				includefoot]{geometry}
      }{
\isBookContribution{%%
	\RequirePackage[left=2.05cm,
					right=2.05cm,
					top=1.8cm,
					bottom=0.75cm,
					paperwidth=170mm,
					paperheight=244mm,
					footskip=20pt,
					headsep=24pt,
					includefoot]{geometry}
	}{
	\RequirePackage[left=5.87cm, %1.27 cm + 0.51 cm + 4.1 cm = 5.87 cm (= 1.27 cm + marginparwidth + marginparsep)
				marginparwidth=4.1cm,
				marginparsep=0.51cm,
				right=1.27cm,
				top=1.27cm,
				bottom=1.08cm,
				footskip=36pt,
				headsep=24pt,
				includehead,
				includefoot]{geometry}
      }
}

%% Preprints have no left column: keep \begin{adjustwidth}{-\extralength} and \tabularx{\fulllength}.
\isPreprints{%
	\setlength{\extralength}{0pt}%
	\setlength{\fulllength}{\textwidth}%
}{}

\isPreprints{}{%
\fancyheadoffset[L]{\extralength} % Header into the margin
\isBookContribution{%
	}{%
	\fancyfootoffset[L]{\extralength}%
    }
} % Footer into the margin

%%%% Commands for landscape page
\newcommand{\startlandscape}{%
\isPreprints{%
	\clearpage
	\paperwidth=\pdfpageheight
	\paperheight=\pdfpagewidth
	\pdfpageheight=\paperheight
	\pdfpagewidth=\paperwidth
	\newgeometry{layoutwidth=297mm, layoutheight=210 mm, left=1.27cm, right=1.27cm, top=1.27cm, bottom=1.08cm, includehead, includefoot}
	\fancyheadoffset{0pt}
	\captionsetup{margin={0cm,0cm}}
      }{%
	\clearpage
	\paperwidth=\pdfpageheight
	\paperheight=\pdfpagewidth
	\pdfpageheight=\paperheight
	\pdfpagewidth=\paperwidth
	\newgeometry{layoutwidth=297mm, layoutheight=210 mm, left=1.27cm, right=1.27cm, top=1.27cm, bottom=1.08cm, includehead, includefoot}
	\fancyheadoffset{0pt}
	\captionsetup{margin={4.6cm,0cm}}
	}
}

\newcommand{\finishlandscape}{%
	\clearpage 
	\paperwidth=\pdfpageheight
	\paperheight=\pdfpagewidth
	\pdfpageheight=\paperheight
	\pdfpagewidth=\paperwidth
	\restoregeometry
	\fancyheadoffset[L]{\extralength}
	\captionsetup{margin={0cm,0cm}}
}

%%%% Figures and tables
\RequirePackage{newfloat}
\DeclareFloatingEnvironment[]{listing}
\DeclareFloatingEnvironment[name=Box]{boxenv}	
\DeclareFloatingEnvironment[]{chart}
\DeclareFloatingEnvironment[]{scheme}
\DeclareFloatingEnvironment[]{graph}
\newcommand{\mdpi@alias@lstlisting}{%
  \ifcsname c@lstlisting\endcsname
    \let\c@lstlisting\c@listing
    \renewcommand{\thelstlisting}{\thelisting}%
    \ifcsname listingname\endcsname
      \let\lstlistingname\listingname
    \fi
    \ifcsname theHlisting\endcsname
      \@namedef{theHlstlisting}{\theHlisting}%
    \fi
    \ifcsname crefalias\endcsname
      \crefalias{lstlisting}{listing}%
    \fi
  \fi
}
\ifdef{\AddToHook}{%
  \AddToHook{begindocument/end}[mdpi/listings]{\mdpi@alias@lstlisting}%
}{%
  \AfterEndPreamble{\mdpi@alias@lstlisting}%
}

% Label format
\RequirePackage{caption}
\DeclareCaptionLabelFormat{custom}
{%
\palatinofont\textbf{#1 #2.}
}
% Separator style
\DeclareCaptionLabelSeparator{custom}{\hspace{-0.15em}}
% Caption format    
\DeclareCaptionFormat{custom}
{%
\palatinofont\small #1#2#3
}
\captionsetup
{format=custom,%
  labelformat=custom,%
  labelsep=custom,
  position=bottom, 	
  labelfont={bf, small, stretch=1.17}, 
  textfont={small, stretch=1.17}, 
  aboveskip=6pt, 
  belowskip=-6pt, 
  singlelinecheck=off, 
  justification=justified
}

\RequirePackage{caption}
\isPreprints{%
\captionsetup[figure]{position=bottom, 	labelfont={bf, small, stretch=1.17}, labelsep=period, textfont={small, stretch=1.17}, aboveskip=6pt, belowskip=-6pt, singlelinecheck=on, justification=justified}

\captionsetup[scheme]{position=bottom,	labelfont={bf, small, stretch=1.17}, labelsep=period, textfont={small, stretch=1.17}, aboveskip=6pt, belowskip=-6pt, singlelinecheck=on, justification=justified}

\captionsetup[listing]{position=top, 		labelfont={bf, small, stretch=1.17}, labelsep=period, textfont={small, stretch=1.17}, aboveskip=6pt, singlelinecheck=on, justification=justified}

\captionsetup[lstlisting]{position=top, 	labelfont={bf, small, stretch=1.17}, labelsep=period, textfont={small, stretch=1.17}, aboveskip=6pt, singlelinecheck=on, justification=justified}

\captionsetup[chart]{position=bottom, 	labelfont={bf, small, stretch=1.17}, labelsep=period, textfont={small, stretch=1.17}, aboveskip=6pt, belowskip=-6pt, singlelinecheck=on, justification=justified}

\captionsetup[table]{position=top, 		labelfont={bf, small, stretch=1.17}, labelsep=period, textfont={small, stretch=1.17}, aboveskip=6pt, singlelinecheck=on, justification=justified}

\captionsetup[boxenv]{position=top, 		labelfont={bf, small, stretch=1.17}, labelsep=period, textfont={small, stretch=1.17}, aboveskip=6pt, singlelinecheck=on, justification=justified}

\captionsetup[graph]{position=bottom, 	labelfont={bf, small, stretch=1.17}, labelsep=period, textfont={small, stretch=1.17}, aboveskip=6pt, belowskip=-6pt, singlelinecheck=on, justification=justified}
}{
\captionsetup[figure]{position=bottom, 	labelfont={bf, small, stretch=1.17}, textfont={small, stretch=1.17}, aboveskip=6pt, belowskip=-6pt, singlelinecheck=off, justification=justified}

\captionsetup[scheme]{position=bottom,	labelfont={bf, small, stretch=1.17}, textfont={small, stretch=1.17}, aboveskip=6pt, belowskip=-6pt, singlelinecheck=off, justification=justified}

\captionsetup[listing]{position=top, 		labelfont={bf, small, stretch=1.17}, textfont={small, stretch=1.17}, aboveskip=6pt, singlelinecheck=off, justification=justified}

\captionsetup[lstlisting]{position=top, 	labelfont={bf, small, stretch=1.17}, textfont={small, stretch=1.17}, aboveskip=6pt, singlelinecheck=off, justification=justified}

\captionsetup[chart]{position=bottom, 	labelfont={bf, small, stretch=1.17}, textfont={small, stretch=1.17}, aboveskip=6pt, belowskip=-6pt, singlelinecheck=off, justification=justified}

\captionsetup[table]{position=top, 		labelfont={bf, small, stretch=1.17}, textfont={small, stretch=1.17}, aboveskip=6pt, singlelinecheck=off, justification=justified}

\captionsetup[boxenv]{position=top, 		labelfont={bf, small, stretch=1.17}, textfont={small, stretch=1.17}, aboveskip=6pt, singlelinecheck=off, justification=justified}

\captionsetup[graph]{position=bottom, 	labelfont={bf, small, stretch=1.17}, textfont={small, stretch=1.17}, aboveskip=6pt, belowskip=-6pt, singlelinecheck=off, justification=justified}
}

%% Consecutive [H] / longfigurecaption: collapse to 12pt.
\newif\ifmdpi@floatskip
\newcommand{\mdpi@floatskip@before}{%
  \par
  \@nobreakfalse
  \ifmdpi@floatskip
    \global\mdpi@floatskipfalse
  \else
    \addvspace{12pt}%
  \fi
}
\newcommand{\mdpi@floatskip@after}{%
  \par
  \@nobreakfalse
  \addvspace{12pt}%
  \nointerlineskip
  \global\mdpi@floatskiptrue
}
\ifdef{\AddToHook}{%
  \AddToHook{para/begin}{\global\mdpi@floatskipfalse}%
}{}

%% Non-floating figure block with a long caption (\captionof{figure}{...}).
%% caption.sty already provides \captionof. No tagging sockets (pdf/xe).
%% Bind the image to the caption skip (caption.sty may \let\@makecaption,
%% so patch \caption@aboveskip).
\newif\ifmdpi@lfc
\renewcommand*\caption@aboveskip{%
  \ifmdpi@lfc
    \par
    \nopagebreak
  \fi
  \vskip\abovecaptionskip
}
\NewDocumentEnvironment{longfigurecaption}{}
 {%
  \mdpi@floatskip@before
  \nopagebreak
  \begingroup
  \mdpi@lfctrue
  \parindent\z@
  \def\@captype{figure}
  \captionsetup{belowskip=0pt,parbox=none}%
  \ignorespaces
 }
 {%
  \par
  \endgroup
  \mdpi@floatskip@after
 }

%% For table footnotes
\newsavebox{\@justcentbox}
\newcommand{\justifyorcenter}[1]{
\sbox \@justcentbox{#1}
\ifdim \wd \@justcentbox >\hsize #1
\else \centerline{#1} \fi
}
%% Journal: always justified in the narrow column (same as table captions),
%% even inside adjustwidth. Preprints: one line centered, wrapped justified,
%% width = \textwidth (same as the table body).
\newsavebox{\mdpi@tablefooter@box}
\newcommand{\mdpi@tablefooter@journal}[1]{%
  \parfillskip=\z@ plus 1fil
  \ifdim\linewidth>\textwidth
    \parshape 1 \dimexpr\linewidth-\textwidth\relax\textwidth
  \fi
  \noindent #1\par
  \parshape 0
}
\newcommand{\mdpi@tablefooter@preprint}[1]{%
  \sbox{\mdpi@tablefooter@box}{#1}%
  \ifdim\wd\mdpi@tablefooter@box>\textwidth
    \parfillskip=\z@ plus 1fil
    \noindent #1\par
  \else
    \noindent\hb@xt@\textwidth{\hfil #1\hfil}\par
  \fi
}
\NewDocumentCommand{\tablefooter}{+m}{%
  \par
  \begingroup
    \parindent\z@
    \footnotesize
    \isPreprints
      {\mdpi@tablefooter@preprint{#1}}
      {\mdpi@tablefooter@journal{#1}}%
  \endgroup
}

%% For text alignment in tables
\renewcommand\tabularxcolumn[1]{m{#1}} % vertical centering
\newcolumntype{C}{>{\centering\arraybackslash}X} % centered text in C columns
\newcolumntype{L}{>{\raggedright\arraybackslash}X} % centered text in L columns
\newcolumntype{R}{>{\raggedleft\arraybackslash}X} % centered text in R columns

%%%% Bullet lists
\setitemize{topsep=3pt,parsep=0pt,itemsep=0pt,leftmargin=*,labelsep=5.5mm,align=parleft}
\setenumerate{topsep=3pt,parsep=0pt,itemsep=0pt,leftmargin=*,labelsep=5.5mm,align=parleft}
\setlist[description]{itemsep=0mm}

%%%% Quote environment
\renewenvironment{quote}{
	\list{}{
		\listparindent=0pt
		\leftmargin=0.75cm
		\rightmargin=0.75cm
		\topsep=3pt
		\parsep=3pt
	}%
	\item\relax
	}
	{\endlist}

%%%% Supplementary file
\ifthenelse{\equal{\@arttype}{Supfile}}{
	\renewcommand{\thefigure}{S\arabic{figure}}%
	\renewcommand{\thetable}{S\arabic{table}}%
	}{}%

%% Link to supplementary material: www.mdpi.com/ISSN-number/volume-number/issue-number/article-number	
\newcommand{\linksupplementary}[1]{\url{https://www.mdpi.com/article/\@doinum/#1}}

%%%% Header and footer (all pages except the first)
\renewcommand\headrule{} %% set line (from fancyhdr) in header to nothing

\pagestyle{fancy}
\lhead{\palatinofont%
	\ifthenelse{\equal{\@journal}{preprints}%
	\OR \equal{\@journal}{preprintschicago}
	\OR \equal{\@journal}{preprintsapa}
	\OR \equal{\@arttype}{Book}
	\OR \equal{\@arttype}{Monograph}}{%
		}{%
		\fontsize{8}{8}\selectfont%
		\ifthenelse{\equal{\@status}{submit}}{%
		      \vspace{2pt}Version {\@ \today} submitted to {\em \journalname}%
			}{%
			\ifthenelse{\equal{\@arttype}{Supfile}}{%
			{\em \journalname} {\bfseries \@pubyear}, {\em \@pubvolume}, %
			\ifthenelse{\equal{\@continuouspages}{\@empty}}{%
				\@articlenumber. %
				}{%
				S\@firstpage\ifnumcomp{\getpagerefnumber{LastPage}}{=}{\@firstpage}{}{--S\pageref*{LastPage}}. %
				}%
			{\url{https://doi.org/\@doinum}}%
			}{%
			{\null\vspace{2pt}\em\journalname\ }{\bfseries\@pubyear}, {\em \@pubvolume}%
			\ifthenelse{\equal{\@continuouspages}{\@empty}}{%
				, \@articlenumber%
				}{}%
			}%
			}\\%
			\isPreprints{}{%
			\rule{\fulllength}{0.4pt}%
			}%
		}%
	}
	
\rhead{\palatinofont%
    \isBookContribution{}{%
	\ifthenelse{\equal{\@arttype}{Supfile}}{%
		\fontsize{8}{8}\selectfont S\thepage{} of S\pageref*{LastPage}%
		}{%
		\ifthenelse{\equal{\@continuouspages}{\@empty}}{%
			\fontsize{8}{8}\selectfont\thepage{} of \pageref*{LastPage}%
			}{%
			\fontsize{8}{8}\selectfont\thepage%
		}%
		}\\%
		\isPreprints{}{%
		\rule{\fulllength}{0.4pt}%
            }%
	}%
}

\cfoot{\palatinofont%
	\isBookContribution{%
		\fontsize{8}{8}\selectfont\thepage
		}{%
	}
}

\isBookContribution{%
    }{%
      \isPreprints{}{%
        \rfoot{\palatinofont%
	   \fontsize{8}{8}\selectfont%
	  {\url{https://doi.org/\@doinum}}%
     }
  }
}

%%%% Article type "Retraction"
\def\@retractiondate{}% Date that the retraction notice was published
\newcommand{\retractiondate}[1]{\gdef\@retractiondate{#1}}
\def\@retractionnoticeyear{}% Year in which the retraction notice was published
\newcommand{\retractionnoticeyear}[1]{\gdef\@retractionnoticeyear{#1}}
\def\@retractionnoticevolume{} % Volume in which the retraction notice was published
\newcommand{\retractionnoticevolume}[1]{\gdef\@retractionnoticevolume{#1}}
\def\@retractionnoticeidnumber{}% Article Number in which the retraction notice was published
\newcommand{\retractionnoticeidnumber}[1]{\gdef\@retractionnoticeidnumber{#1}}
\def\@retractionnoticedoi{}  % DOI published retraction notice
\newcommand{\retractionnoticedoi}[1]{\gdef\@retractionnoticedoi{#1}}
\newcommand{\printretraction}{
\ifthenelse{\equal{\@retractiondate}{\@empty}}{}{%
	\RequirePackage{draftwatermark}
	\SetWatermarkText{RETRACTED}
	\SetWatermarkScale{0.8}
	\fancypagestyle{plain}{
	\fancyhf{}
	\fancyfoot[L]{
		\footnotesize%
		\st{\mbox{\textit{\journalname} \textbf{\@pubyear}, \textit\@pubvolume, }}%
		\ifthenelse{\equal{\@continuouspages}{\@empty}}{%
			\st{\@articlenumber}%
			}{%
			\st{\@firstpage}\ifnumcomp{\getpagerefnumber{LastPage}}{=}{\@firstpage}{}{\st{--\mbox{\pageref*{LastPage}}}}%
			}%
		\\This paper has been retracted. A retraction notice was published on \@retractiondate{} %
		in \textit{\@journalfull} \textbf{\@retractionnoticeyear}, \textit{\@retractionnoticevolume}, \@retractionnoticeidnumber. https://doi.org/\@retractionnoticedoi
	}%
	\fancyfoot[R]{
		\footnotesize%
		\st{{%
		\href{https://doi.org/\@doinum}%
		{https://doi.org/\@doinum}}}%
	}%
	\renewcommand{\footrulewidth}{0.4pt}%
	}
   }
}

%%%% Bibliography
\renewcommand\bibname{References} % Backwards compatibility for book production
\renewcommand\@biblabel[1]{#1.\hfill}
\def\thebibliography#1{
\emergencystretch 2em
\@ifundefined{mdpi@ttl@addcontentsline@orig}{}{\let\ttl@addcontentsline\mdpi@ttl@addcontentsline@orig}%
\titleformat {\section} [block] {\raggedright \fontsize{12}{12}\selectfont\bfseries} {} {0pt} {}
     \isBookContribution{}{% to remove the section from the TOC in books
	\@ifundefined{phantomsection}{}{\phantomsection}%
	\addcontentsline{toc}{section}{\@reftitle}%
	\section*{\@reftitle}%
}
\fontsize{9}{11}\selectfont
\list{{\arabic{enumi}}}{\def\makelabel##1{\hss{##1}}
\topsep=0\p@
\parsep=0\p@
\partopsep=0\p@
\itemsep=0\p@
\labelsep=1.5mm
\isAPAandChicago{%
	\ifthenelse{\equal{\@externalbibliography}{\@empty}}{%
		\itemindent=-7.7mm
		}{%
		\itemindent=-3.3mm}%
		}{%
	\itemindent=0\p@}
\settowidth\labelwidth{\footnotesize[#1]}%
\leftmargin\labelwidth
\advance\leftmargin\labelsep
\usecounter{enumi}}
}
\let\endthebibliography=\endlist

%%%% Publisher's note
\newcommand{\PublishersNote}{
\null\par\noindent\fontsize{9}{11}\selectfont\textbf{Disclaimer/Publisher's Note:} The statements, opinions and data contained in all publications are solely those of the individual author(s) and contributor(s) and not of MDPI and/or the editor(s). MDPI and/or the editor(s) disclaim responsibility for any injury to people or property resulting from any ideas, methods, instructions or products referred to in the content.
}

%%%% Copyright info
\newcommand{\cright}{%
        \ifthenelse{\equal{\@arttype}{Supfile}}{%
		}{%
		\ifthenelse{\equal{\@status}{submit}}{%
		\fontdimen2\font=1.2pt
			\raggedright\textbf{Copyright: }\copyright{} {\@ \the\year} by the \@authornum. %
			Submitted to {\em\journalname} for possible open access publication under the terms and %
                   conditions of the %
			}{%
			{\raggedright\textbf{Copyright:} \copyright \ {\@copyrightyear} by the \@authornum. %
                    \ifthenelse{\equal{\@societyowner}{}}{}{%
                    Published by MDPI on behalf of the {\@societyowner}.} 
			 Licensee MDPI, Basel, Switzerland. This article is an open access article distributed under the terms %
                    and conditions of the %
			  }
		   }%
                \ifthenelse{\equal{\@journal}{ijtpp}}{%
                \href{https://creativecommons.org/licenses/by-nc-nd/4.0/}{Creative Commons Attribution %
                (CC BY-NC-ND) license}}{\href{https://creativecommons.org/licenses/by/4.0/}%
                {Creative Commons Attribution (CC~BY) license}}. 
	}
}
	
%%%% For tables XML2PDF
\RequirePackage{seqsplit} % Use for split table column
  \newlength{\cellWidtha}
  \newlength{\cellWidthb}
  \newlength{\cellWidthc}
  \newlength{\cellWidthd}
  \newlength{\cellWidthe}
  \newlength{\cellWidthf}
  \newlength{\cellWidthg}
  \newlength{\cellWidthh}
  \newlength{\cellWidthi}
  \newlength{\cellWidthj}
  \newlength{\cellWidthk}
  \newlength{\cellWidthl}
  \newlength{\cellWidthm}
  \newlength{\cellWidthn}
  \newlength{\cellWidtho}
  \newlength{\cellWidthp}
  \newlength{\cellWidthq}
  \newlength{\cellWidthr}
  \newlength{\cellWidths}
  \newlength{\cellWidtht}
  \newlength{\cellWidthu}
  \newlength{\cellWidthv}
  \newlength{\cellWidthw}
  \newlength{\cellWidthx}
  \newlength{\cellWidthy}
  \newlength{\cellWidthz}
  \newlength{\cellWidthA}
  \newlength{\cellWidthB}
  \newlength{\cellWidthC}
  \newlength{\cellWidthD}
  \newlength{\cellWidthE}
  \newlength{\cellWidthF}
  \newlength{\cellWidthG}
  \newlength{\cellWidthH}
  \newlength{\cellWidthI}
  \newlength{\cellWidthJ}
  \newlength{\cellWidthK}
  \newlength{\cellWidthL}
  \newlength{\cellWidthM}
  \newlength{\cellWidthN}
  \newlength{\cellWidthO}
  \newlength{\cellWidthP}
  \newlength{\cellWidthQ}
  \newlength{\cellWidthR}
  \newlength{\cellWidthS}
  \newlength{\cellWidthT}
  \newlength{\cellWidthU}
  \newlength{\cellWidthV}
  \newlength{\cellWidthW}
  \newlength{\cellWidthX}
  \newlength{\cellWidthY}
  \newlength{\cellWidthZ}
 \newcommand{\PreserveBackslash}[1]{\let\temp=\\#1\let\\=\temp} % For table column setting in XML2PDF

\endinput