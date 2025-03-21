From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miktex: init at 25.2
Date: Fri, 21 Mar 2025 09:46:21 +0000
Message-ID: <391729.c2742846612@nixpkgs.nixlore.dev>
In-Reply-To: <391729@nixpkgs.nixlore.dev>
References: <391729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391729#issuecomment-2742846612
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think nix user still need the linked toolset provided by miktex, e.g. latexmk, pdflatex, bibtex, They are differ from that in texlive packages as they are wrappers of miktex-* and can download missing tex packages when needed.
