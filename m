From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] npmHooks.npmInstallHook: avoid script output in npm pack command
Date: Tue, 14 Nov 2023 00:49:07 +0000
Message-ID: <267310.c1809366272@nixpkgs.nixlore.dev>
In-Reply-To: <267310@nixpkgs.nixlore.dev>
References: <267310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267310#issuecomment-1809366272
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * audiobookshelf
> * emscriptenPackages.libxml2
> * emscriptenPackages.libxml2.bin
> * emscriptenPackages.libxml2.dev
> * emscriptenPackages.libxml2.doc
> * emscriptenPackages.xmlmirror
> * emscriptenPackages.xmlmirror.doc
> * faustStk
> * magnetophonDSP.ConstantDetuneChorus

It looks like these failures are all present on `release-23.05` already, so this should have no regression
