From: "ALEZ-DEV" <ALEZ-DEV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Oracle instant Client libraries
Date: Thu, 04 Jul 2024 13:53:16 +0000
Message-ID: <310876.c2209055942@nixpkgs.nixlore.dev>
In-Reply-To: <310876@nixpkgs.nixlore.dev>
References: <310876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310876#issuecomment-2209055942
X-GitHub-Login: ALEZ-DEV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the libraries seems to be in the lib version of the package :
![image](https://github.com/NixOS/nixpkgs/assets/38623465/40865fae-96cd-43c2-a5af-a97e3233e686)

I don't know why these two packages are separate, I think there would be a solution to link the two ?
like adding the `LD_LIBRARY_PATH` to the `<id>-oracle-instantclient-21.10.0.0.0-lib` ?
