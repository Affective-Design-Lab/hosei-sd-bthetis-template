%
%        法政大学デザイン工学部システムデザイン学科卒業研究・卒業制作概要集 スタイルファイル
%                                 (ROBOMECHのスタイルファイルをfolk)
%               Ver. 1.0          by E.Uchibe
%               Ver. 2.0          by ROBOMECH2014 executive committee
%               Ver. 2.1          by ROBOMECH2022 program committee (modified for changing caption styles)
%               Ver. 3.0          by Rintaro Chujo and Yuchi Yahagi
%

%--- 和文フォントサイズを正確に合わせるために，jsarticleのフォントサイズ指定を修正 ---
\NeedsTeXFormat{pLaTeX2e}
\ProvidesClass{sdabstract}[2025/01/09 My extended jsarticle class]

\DeclareOption{10ptj}{\def\jsc@magscale{1.085}}
\DeclareOption{10.5ptj}{\def\jsc@magscale{1.139}}
\DeclareOption{11ptj}{\def\jsc@magscale{1.194}}
\DeclareOption{12ptj}{\def\jsc@magscale{1.302}}

% fleqn など、jsarticle に本来あるオプションはそのまま「jsarticle」に渡す
\DeclareOption{fleqn}{\PassOptionsToClass{fleqn}{jsarticle}}

% ボールドのフォントが用意されていない時に，Wordのような擬似ボールドを有効にするオプション
\newif\if@enableFakebold  % 「fakebold を有効にするかどうか」のフラグ
\DeclareOption{fakebold}{\@enableFakeboldtrue}

% 上記以外の未定義オプションが来た場合もそのまま jsarticle に渡す
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{jsarticle}}

\ProcessOptions\relax

% 最後に jsarticle を読み込む
\LoadClass{jsarticle}
%--- jsarticleの改変ここまで -------------------------------------------------

\typeout{Document Style Option For Dept. of Engineering and Design, Hosei University by Rintaro Chujo and Yuchi Yahagi}

\RequirePackage{titlesec} % titlesec パッケージの読み込み
\RequirePackage{fancyhdr}
\RequirePackage{balance}
\RequirePackage{newtxtext,newtxmath} % 欧文フォントをtimes new romanにする

\newlength{\bpt}
\setlength{\bpt}{1.081444pt}


\def\@twoc{}
\twocolumn
\sloppy
\flushbottom
% 最終ページの左右の段の高さを揃える
\AtEndDocument{\balance}

% 手動調整用コマンド
\newcommand{\adjustlastpage}{
    \enlargethispage{\baselineskip}
}


% 拡大縮小スケールを無効化
\pdfpagewidth=\paperwidth
\pdfpageheight=\paperheight

% hyperrefなどによるスケール変更を防止
\AtBeginDocument{%
  \special{papersize=\the\paperwidth,\the\paperheight}%
  \ifx\pdfoutput\undefined\else
    \ifnum\pdfoutput>0
      \pdfhorigin=1in
      \pdfvorigin=1in
    \fi
  \fi
}

% デバッグ用：ページサイズを明示的に確認する
\RequirePackage{atbegshi} % 任意
\AtBeginShipoutFirst{%
  \typeout{PDF Page Size: Width=\the\paperwidth, Height=\the\paperheight}%
  % \typeout{Current Font Size: \the\normalsize pt}
}

% dvipdfmx用の擬似的にboldに見せかけるコマンド
\if@enableFakebold
    \newcommand{\fakebold}[2][0.3]{%
      \begingroup
      % ここで PDF グラフィック状態を保存 (q) して、
      % 2 Tr (テキストストロークを太らせるモード) と
      % #1 w (線幅設定) をまとめて実行
      \special{pdf:literal direct {q 2 Tr #1 w}}%
      #2%
      % グラフィック状態を復元 (Q) して閉じる
      \special{pdf:literal direct {Q}}%
      \endgroup
    }
  \renewcommand{\textbf}{\fakebold}
  \let\bf\textbf
\fi


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       サイズの設定
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\textheight     257mm %           % 297mm - 25mm(head) - 15mm(bottom)
\textwidth      180mm %           % 210mm - 15mm(left) - 15mm(right)

\topmargin      -20.4mm            % 25mm(head) 
\headheight     14.5mm
\headsep        3.5mm

\oddsidemargin  -10.4mm            % 15mm(left)
\evensidemargin -10.4mm
\columnsep      7.5mm
\parindent      1zw

% 行間の設定
% \setlength{\baselineskip}{4.2mm}
\renewcommand{\baselinestretch}{1.0}
% \renewcommand{\baselinestretch}{0.93}
%\kanjiskip=0.023zw plus 0.015zw minus 0.015zw

% for list environment
\leftmargini   2em
\leftmarginv   .5em
\leftmarginvi  .5em

% for footnote
\marginparwidth 48pt
\marginparsep   10\bpt

\abovecaptionskip	0pt
\belowcaptionskip	-3pt

% for equation
\setlength{\mathindent}{1zw}

\pagestyle{fancy}

% ヘッダーの設定
% \fancyhead[C]{2024年度法政大学デザイン工学部システムデザイン学科卒業研究・卒業制作概要集}
\fancyhead[L]{} % 左側のヘッダーを空に
\fancyhead[R]{} % 右側のヘッダーを空に

% フッターを空にする
\fancyfoot[C]{}
\fancyfoot[L]{}
\fancyfoot[R]{}


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Citation  文中の引用番号をかっこなしとする．
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\renewcommand{\@cite}[2]{{#1\if@tempswa , #2\fi}}
%       文献引用番号を肩に乗せる．
\def\@cite#1#2{$^{\mbox{\scriptsize {#1\if@tempswa , #2\fi})}}$}
% \def\@cite#1#2{（文献#1\if@tempswa , #2\fi）}
\def\@biblabel#1{#1)}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% figure, table caption を2行以上処理するために
% caption の出力形式も変える．
%
% \@makecaption{NUMBER}{TEXT} : Macro to make a figure or table caption.  
%      NUMBER : Figure or table number--e.g., 'Figure 3.2' 
%      TEXT   : The caption text.
%  Macro should be called inside a \parbox of right width, with \normalsize.
% changed 25 Jun 86 to fix according to Howard Trickey:
% instead of \unhbox\@tempboxa\par we do #1: #2\par
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\long\def\@makecaption#1#2{
   \vskip 5pt 
   \setbox\@tempboxa\hbox{#1　#2}
   \ifdim \wd\@tempboxa >\hsize   % IF longer than one line:
       \@hangfrom{#1 }#2\par %\ignorespaces #2\strut \par %chaged on 89-09-07
       %#1 #2\par                 %   THEN set as ordinary paragraph.
     \else                        %   ELSE  center.
       \hbox to\hsize{\hfil\box\@tempboxa\hfil}  
   \fi}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%       Fig. 環境の caption を " {\bf Fig. ?} " に変える

%\long\def\@makecaption#1#2{
% \vskip 10\bpt 
% \setbox\@tempboxa\hbox{#1 #2}
% \ifdim \wd\@tempboxa >\hsize \unhbox\@tempboxa\par \else \hbox
%to\hsize{\hfil\box\@tempboxa\hfil} 
% \fi}
%\def\fnum@figure{{\textbf Fig.\thefigure}}
\def\fnum@figure{{図\thefigure}} 

%       Table 環境の caption を `` {\textbf Table ?}'' に変える
%\def\fnum@table{{\textbf Table \thetable}}
\def\fnum@table{{表 \thetable}}

\def\reffig#1{{図 }\ref{#1}}
\def\reftab#1{{表 }\ref{#1}}
\def\refeqn#1{{式 }(\ref{#1})}

\setlength{\abovedisplayskip}{10pt}
\setlength{\belowdisplayskip}{10pt}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% 章題の調整
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% \def\section{\@startsection {section}{1}{\z@}{0.8zh plus 0.2zh minus
%     0.2zh}{0.4zh plus 0.1zh minus 0.1zh}{\centering\normalsize\textbf}}
% \def\subsection{\@startsection{subsection}{2}{\z@}{0.8zh plus 0.15zh
%     minus 0.15zh}{0.1zh plus 0.1zh minus 0zh}{\small\textbf}}
% \def\subsubsection{\@startsection{subsubsection}{3}{\z@}{0.2zh plus
%     0.1zh minus 0.1zh}{0.1zh plus 0.1zh minus 0.1zh}{\small\textbf}}
% \def\paragraph{\@startsection{paragraph}{4}{\z@}{0zh}{0zh}{\small\textbf}}
% \def\subparagraph{\@startsection{subparagraph}{4}{\parindent}{0zh}{0zh}{\small\textbf}}

\renewcommand{\section}{\@startsection {section}{1}{\z@}
   {\ifdim \pagetotal=\z@    % "ページ先頭"判定の代用
       0pt
     \else
       11pt
     \fi}%
   {0pt}%
   {\normalsize\textbf}}
\renewcommand{\subsection}{\@startsection{subsection}{2}{\z@}%
   {\ifdim \pagetotal=\z@    % "ページ先頭"判定の代用
       0pt
     \else
       0pt
     \fi}%
   {0pt}%
   {\normalsize\textbf}}
\renewcommand{\subsubsection}{\@startsection{subsubsection}{3}{\z@}%
   {\ifdim \pagetotal=\z@    % "ページ先頭"判定の代用
       0pt
     \else
       0pt
     \fi}%
   {0pt}%
   {\normalsize\textbf}}
\renewcommand{\paragraph}{\@startsection{paragraph}{4}{\z@}%
   {\ifdim \pagetotal=\z@    % "ページ先頭"判定の代用
       0pt
     \else
       0pt
     \fi}%
   {0pt}%
   {\normalsize\textbf}}
\renewcommand{\subparagraph}{\@startsection{subparagraph}{5}{\z@}%
   {\ifdim \pagetotal=\z@    % "ページ先頭"判定の代用
       0pt
     \else
       0pt
     \fi}%
   {0pt}%
   {\normalsize\textbf}}
% セクションのスタイルと余白設定
% \ModifyHeading{section}{
%   afterindent = true,         % 次の段落をインデント
%   font        = \normalsize\textbf, % 見出しのフォント指定
%   label_format= {\thesection}, % 「1.」のように表示したいならピリオドをつける
%   after_label_space = 1mm,    % 番号と見出しタイトルの間隔
% }

% \titleformat{\subsection} % subsection の形式
%   {\normalsize\textbf}
%   {\thesubsection}{1mm}{}

% \titleformat{\subsubsection} % subsubsection の形式
%   {\normalsize\textbf}
%   {\thesubsubsection}{1mm}{}

% \titleformat{\paragraph} % paragraph の形式
%   {\normalsize\textbf}
%   {}{0em}{} % 番号なし

% \titleformat{\subparagraph} % subparagraph の形式
%   {\normalsize\textbf}
%   {}{0em}{} % 番号なし

% % スペース調整（上に12ptの余白を作成）
% \titlespacing*{\section}{0pt}{\ifdim\pagetotal=0pt 0pt\else 12pt\fi}{0pt} % 上に12pt、下に0pt
% \titlespacing*{\subsection}{0pt}{\ifdim\pagetotal=0pt 0pt\else 0pt\fi}{0pt}
% \titlespacing*{\subsubsection}{0pt}{\ifdim\pagetotal=0pt 0pt\else 0pt\fi}{0pt}
% \titlespacing*{\paragraph}{0pt}{\ifdim\pagetotal=0pt 0pt\else 0pt\fi}{0pt}
% \titlespacing*{\subparagraph}{0pt}{\ifdim\pagetotal=0pt 0pt\else 0pt\fi}{0pt}




%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% ここから原@電総研(hara@etl.go.jp)さんのスタイルのパクリ
% title, author, affiliation, mauthor などの設定が可能．
%
%  Fonts define
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\def\titlefont#1#2{\gdef\@titlefont{#1}\gdef\@etitlefont{#2}}
\def\authorfont#1#2{\gdef\@authorfont{#1}\gdef\eauthorfont{#2}}
\def\affiliationfont#1#2{\gdef\@affiliationfont{#1}\gdef\@eaffiliationfont{#2}}

\renewcommand*\Large{\@setfontsize\Large{15\bpt}{18pt}}
\renewcommand*\large{\@setfontsize\large{11\bpt}{13pt}}
\renewcommand*{\normalsize}{\fontsize{10\bpt}{11pt}\selectfont}
\renewcommand\thesection{\arabic{section}.}
\renewcommand\thesubsection{\arabic{section}.\arabic{subsection}}

\renewcommand{\@seccntformat}[1]{\csname the#1\endcsname\hspace{2pt}} % スペースを削除

% % トークン列を比較するためのヘルパーマクロ
% \newcommand{\ifsectiontype}[2]{%
%   \def\@tempa{#1}%
%   \def\@tempb{#2}%
%   \ifx\@tempa\@tempb
%     % True: #1 == #2
%     \expandafter\@firstoftwo
%   \else
%     % False: #1 != #2
%     \expandafter\@secondoftwo
%   \fi
% }

% % sectionとsubsectionでスペースを分ける
% \renewcommand{\@seccntformat}[1]{%
%   \ifsectiontype{#1}{section}{%
%     \csname the#1\endcsname\hspace{1pt}% sectionの後のスペース（5ptに設定）
%   }{%
%     \ifsectiontype{#1}{subsection}{%
%       \csname the#1\endcsname\hspace{2pt}% subsectionの後のスペース（2ptに設定）
%     }{%
%       \csname the#1\endcsname\hspace{2pt}% 他の場合（デフォルトのスペース）
%     }%
%   }%
% }


\renewcommand{\figurename}{図}
\renewcommand{\tablename}{表}


\gdef\@titlefont{\fontsize{15\bpt}{18pt}\selectfont}
\gdef\@subtitlefont{\large\selectfont}
\gdef\@authorfont{\fontsize{12\bpt}{13pt}\selectfont}
\gdef\@affiliationfont{\normalsize}
\gdef\@eauthorfont{\small} % 英語の著者名のフォント
\gdef\@eaffiliationfont{\small} % 英語の所属のフォント
\gdef\headerfont{\normalsize}

\def\abst#1{\gdef\@abst{#1}}
\def\title#1#2{\gdef\@title{#1} \gdef\@subtitle{#2}}
\def\ThDatePlace#1#2#3{\gdef\@Th{#1} \gdef\@Date{#2} \gdef\@Place{#3}}

%
%       macro for author & affiliation
%
\newtoks\tmptoki
\newtoks\tmptokii

\def\leftappend#1::#2\to#3{%
  \tmptoki={\\{#1::#2}}
  \ifx#3\empty
    \edef#3{\the\tmptoki}
  \else
    \tmptokii=\expandafter{#3}
    \edef#3{\the\tmptokii\the\tmptoki}
  \fi
}

\def\lop#1\to#2{\expandafter\lopoff#1\lopoff#1#2}
\long\def\lopoff\\#1#2\lopoff#3#4{\def#4{#1}\def#3{#2}}
%
% macro for author & mauthor
%
\let\@autor=\empty
\def\printauthor{%
\ifx\@author\empty
 \let\next=\relax
\else
 \let\next=\printauthor
 \lop\@author\to\a
 \expandafter\print\a
\fi
\next}


\def\print#1::#2{
  \hbox{#1}
  \c@header=#2
  \headermark%
  \hskip\columnsep
}
\let\@eautor=\empty
\def\printeauthor{%
\ifx\@eauthor\empty
 \let\next=\relax
\else
 \let\next=\printeauthor
 \lop\@eauthor\to\a
 \expandafter\print\a
\fi
\next}


%
% macro for affliation
%
\def\affiliation#1#2{%
\@ifnextchar[{\@@organization{#1}{#2}}{\@@organization{#1}{#2}[0]}}

\let\@organization=\empty
\let\@eorganization=\empty

\def\@@organization#1#2[#3]{%
\leftappend#1::#3\to\@organization
\leftappend#2::#3\to\@eorganization
}

\def\printorganization{%
\ifx\@organization\empty
  \let\next=\relax
\else
  \let\next=\printorganization
  \lop\@organization\to\a
  \expandafter\printo\a
\fi
\next}
\def\printeorganization{%
\ifx\@eorganization\empty
  \let\next=\relax
\else
  \let\next=\printeorganization
  \lop\@eorganization\to\a
  \expandafter\eprinto\a
\fi
\next}

\def\printo#1::#2{%
  \orgmark{#2}%
  \hbox{#1}
  \hskip\columnsep
}
\def\eprinto#1::#2{%
  \orgmark{#2}%
  \hbox{#1}
  \hskip\columnsep
}

% \def\author#1#2{\@ifnextchar[{\@@author{#1}{#2}}{\@@author{#1}{#2}[0]}}
% \def\@@author#1#2[#3]{\leftappend#1::#3\to\@author
% \leftappend#2::#3\to\@eauthor}%
% \def\mauthor#1#2{\@ifnextchar[{\@@author{$\bigcirc$#1}{$\bigcirc$#2}}{\@@author{$\bigcirc$#1}{$\bigcirc$#2}[0]}}

% \let\@author=\empty
% \let\@eauthor=\empty

%
% dagger mark
%
\newcount\c@header
\def\headermark{%
$^{%
\ifcase\c@header
\or \dagger
\or \dagger\dagger
\or \dagger\dagger\dagger
\or \dagger\dagger\dagger\dagger
\else \dagger\dagger\dagger\dagger\dagger%
\fi%
}$
}

\def\orgmark#1{%
$^{%
\ifcase #1
\or \dagger
\or \dagger\dagger
\or \dagger\dagger\dagger
\or \dagger\dagger\dagger\dagger
\else \dagger\dagger\dagger\dagger\dagger%
\fi%
}$
}

%
%  \maketitle 
%       request \MagTitle{}, \title{}{}, \author{}{}, \affiliation{}{}
%

\def\maketitle{\par
 \begingroup
\def\thefootnote{\fnsymbol{footnote}}
\def\@makefnmark{\hbox 
 to 0pt{$^{\@thefnmark}$\hss}} 
 \if@twocolumn 
 \twocolumn[\@maketitle] 
 \else \newpage
 \global\@topnum\z@ \@maketitle \fi\@thanks
 \endgroup
 \setcounter{footnote}{0}
 \let\maketitle\relax\let\@maketitle\relax
 \gdef\@etitle{}\let\thanks\relax} 

\def\@maketitle{\newpage
 \null

% 日本語，英語のタイトルの表示 %%%%%%%%%%%%%%%%%%%

 \begin{center}
 {\@titlefont \@title}     % 日本語のタイトル
 \vskip 0.8mm%
 {\@subtitlefont \@subtitle}     % 日本語のタイトル
 \vskip 0.8mm%
% 日本語，英語の著者名の表示 %%%%%%%%%%%%%%%%%%%
 {\@authorfont \@author}

% 日本語，英語の所属の表示 %%%%%%%%%%%%%%%%%%%

% \ifx\@organization\empty%
% \else%
%  \vskip 0.5em
%   \vbox{%
%     \@affiliationfont%
%     \hsize=\textwidth%
%     \leftskip=0pt plus 1fill%
%     \rightskip=0pt plus 1fill%
%     \leavevmode\printorganization%
%   }%
% \fi%

% \ifx\@organization\empty%
% \else%
%  \vskip 0.2em
%   \vbox{%
%     \@eaffiliationfont%
%     \hsize=\textwidth%
%     \leftskip=0pt plus 1fill%
%     \rightskip=0pt plus 1fill%
%     \leavevmode\printeorganization%
%   }%
% \fi%

 \end{center}
 \vskip -1mm
 }

%       abstだけを1段組で出力する
\def\abstract#1{\long\def\@abstract{#1}}
\def\@abstract{}

\def\keywords#1{\long\def\@keywords{#1}}
\def\@keywords{}

\let\@oldmaketitle=\@maketitle
\def\@maketitle{
  \@oldmaketitle
  \vskip 0.5zh
}

% 参考文献リストのためのコマンド ------------------------
\makeatletter
\def\urlj{%
\@ifnextchar[%% ]
{\n@urlj}
{\@urlj}
}

\def\n@urlj[#1]#2{%
\normalfont 
\if #11\relax
入手先\\ \else%
\fi
\normalfont $\langle$\nobreak{#2}\nobreak$\rangle$}

\def\@urlj#1{%
\normalfont 入手先$\langle$\nobreak{#1}\nobreak$\rangle$}


\def\urle{%
\@ifnextchar[%% ]
{\n@urle}
{\@urle}
}


\def\n@urle[#1]#2{%
\normalfont 
\if #11\relax
available \\ from \else%
\if #12\relax
available from \\ \else
\fi\fi
$\langle$\nobreak{#2}\nobreak$\rangle$}

\def\@urle#1{%
\normalfont available from $\langle$\nobreak{#1}\nobreak$\rangle$}

\def\refdatej#1{\normalfont （参照{#1}）\<}
\def\refdatee#1{\normalfont (accessed {#1})}

\def\doi#1{\normalfont DOI: #1}

%% v1.5
\def\：{\makebox[1zw][l]{：}}
% \prebreakpenalty34=1000%%% '' penalty
% \postbreakpenalty92=1000%%% `` penalty
% \def\：{\nobreak\protect\makebox[1\zw][l]{：}\ignorespaces}
\makeatother
% 参考文献リストのためのコマンド（ここまで） ------------------------


% end of file
