From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miktex: init at 25.2
Date: Fri, 21 Mar 2025 09:50:06 +0000
Message-ID: <391729.c2742856605@nixpkgs.nixlore.dev>
In-Reply-To: <391729@nixpkgs.nixlore.dev>
References: <391729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391729#issuecomment-2742856605
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be possible to make miktex use the bin files in the nix store directly and skip the setup?

I got it, i have done this in postfixup via miktexsetup finish and move the links to out/bin。still, one need to run miktexsetup to init his config directoy, but links to exec will not be generated again as they have been provided in nix store.
