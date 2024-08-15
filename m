From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shapelib: 1.6.0 - 1.6.1
Date: Thu, 15 Aug 2024 03:59:38 +0000
Message-ID: <334765.c2290524866@nixpkgs.nixlore.dev>
In-Reply-To: <334765@nixpkgs.nixlore.dev>
References: <334765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334765#issuecomment-2290524866
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 334765` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- pytrainer
- pytrainer.dist

  8 packages built:

- gnudatalanguage
- gpsbabel
- gpsbabel-gui
- gpsbabel-gui.doc
- shapelib
- tilemaker
- viking
- xastir

* `pytrainer` fails due to `python3.10-aiohttp` dependency build failure
