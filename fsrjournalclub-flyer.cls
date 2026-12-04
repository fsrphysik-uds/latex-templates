% Copyright (C) 2026 Fachschaftsrat Physik der Universität des Saarlandes
%
% This work may be distributed and/or modified under the
% conditions of the LaTeX Project Public License, either version 1.3c
% of this license or (at your option) any later version.
% The latest version of this license is in
%   https://www.latex-project.org/lppl.txt
% and version 1.3c or later is part of all distributions of LaTeX
% version 2008 or later.
%
% This work has the LPPL maintenance status `maintained'.
% The Current Maintainer of this work is Jannik Zenker.
%
% This work consists of the files fsrbase.sty and fsrprotocol.cls.
% The logo media/fsr-logo.png is NOT part of this work and is not
% covered by the LPPL (see README.md).
%
% --- Dokumentenklasse für Journalclub-Flyer --- %
% Basis der Fachschaftsprotokolle ist die Die Dokumentklasse "scrartcl". Die Einstellungen in der Reihnefolge:
% fontsize: Schriftgröße
% paper: Papierformat
% pagesize: Papierformat im PDF ("auto" überträgt das Papierformat aus der Option "paper" auf diese Option).
% parskip: Setzt bei neuen Absätzen einen etwas größeren Abstand zum vorherigen Abschnitt, statt die Zeile einzurücken (ähnlich zu Microsoft Word),
% DIV: Steuert die sogenannte "Satzspiegelberechnung". Diese kontrolliert, wie groß das Verhältnis zwischen Randbereich und Textbereich ist.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{fsrjournalclub-flyer}
\LoadClass[fontsize=12pt, parskip=half, DIV=19]{scrartcl}
\KOMAoptions{paper=a5, pagesize=auto}
\renewcommand{\familydefault}{\sfdefault} % Sans-Serif Schriftart laden
\pagenumbering{gobble}
\recalctypearea % Satzspiegel für A5 neu berechnen (sonst bleibt die A4-Textbreite stehen)
\RequirePackage{fsrbase} % Paket, welches default optionen für alle Dokumente des FSR enthält (z.B. Farben, Standard-Pakete oder ein Befehl fürs Logo)

\RequirePackage{tikz} % Für den dekorativen Seitenrahmen
\RequirePackage{tcolorbox} % Für die farbigen Boxen

% --- Farben --- %
% Dunkelblau der Universität des Saarlandes (Wert ggf. mit dem Corporate-Design-Handbuch abgleichen)
\definecolor{udsblue}{HTML}{003C71}
\definecolor{darkblue}{HTML}{173B65}

% --- Variablen --- %
\newlength{\fsrframeinset}\setlength{\fsrframeinset}{5mm}   % Abstand des Rahmens zum Papierrand
\newlength{\fsrframewidth}\setlength{\fsrframewidth}{1pt} % Linienstärke des Rahmens

% --- Befehle --- %

% Dünner Zierrahmen auf jeder Seite (liegt im Hintergrund, beeinflusst den Satzspiegel nicht)
\AddToHook{shipout/background}{%
	\put(0pt,-\paperheight){%
		\begin{tikzpicture}
			\useasboundingbox (0,0) rectangle (\paperwidth,\paperheight);
			\draw[udsblue, line width=\fsrframewidth, rounded corners=2mm]
			(\fsrframeinset,\fsrframeinset) rectangle
			(\paperwidth-\fsrframeinset,\paperheight-\fsrframeinset);
		\end{tikzpicture}%
	}%
}

% Kopfzeile: Überschriftsbox links, Logo rechts
\newcommand{\Printheader}{%
	\noindent
	\begin{minipage}{0.7\linewidth}
		\begin{tcolorbox}[colback=darkblue, colframe=darkblue, arc=3mm, halign=center]
			\color{white}\sffamily\bfseries\huge Bachelor-Journal-Club
		\end{tcolorbox}
	\end{minipage}%
	\hfill
	\begin{minipage}{0.3\linewidth}
		\hfill
		\fsrlogo[3cm]
	\end{minipage}%
	{\parfillskip=0pt\par}% KOMA (parskip=half) setzt \parfillskip auf min. 1em, die Zeile ist aber exakt \linewidth breit
	\vspace{1.5em}
}

% Infoblock: links Wann und Wo, rechts die Gäste
\newcommand{\Printinfo}{%
	{\centering
		Die Arbeitsgruppen der Fachrichtung Physik stellen ihre Forschung vor und zeigen euch Möglichkeiten für eure Bachelorarbeit!
	\par}
	\vspace{1.5em}
	\noindent
	\begin{minipage}[t]{0.47\linewidth}
		\textbf{Wann?}\\
		\Datum\\
		\Uhrzeit

        \vspace{1em}

		\textbf{Wo?}\\
		\Ort
	\end{minipage}%
	\hfill
	\begin{minipage}[t]{0.47\linewidth}
		\textbf{Gästeliste}\\
		\Gaesteliste
	\end{minipage}
	\par
}

% Prüft, ob ein Makro in der main.tex definiert wurde
\newcommand{\Checkrequiredmacro}[1]{%
	\@ifundefined{#1}{%
		\ClassError{fsrjournalclub-flyer}{Makro \expandafter\string\csname#1\endcsname\space ist nicht definiert}{Bitte definiere \expandafter\string\csname#1\endcsname\space vor \string\begin{document}.}%
}{}%
}

% --- Fester Dokumentinhalt --- %
\AtBeginDocument{%
	\Checkrequiredmacro{Datum}
	\Checkrequiredmacro{Uhrzeit}
	\Checkrequiredmacro{Ort}
	\Checkrequiredmacro{Gaesteliste}
	\Printheader
	\Printinfo
	\centering\textbf{\LARGE Wir freuen uns auf euer Kommen!}
}
