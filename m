From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] activitywatch: 0.12.2 -> 0.13.2
Date: Wed, 23 Oct 2024 16:21:16 +0000
Message-ID: <319121.c2432779418@nixpkgs.nixlore.dev>
In-Reply-To: <319121@nixpkgs.nixlore.dev>
References: <319121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319121#issuecomment-2432779418
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NickCao hope you don't mind me bringing you in here, but wanted to ask rq if I'm doing `buildPythonApplication` correctly.

I don't see obvious problems. A nitpick is we do prefer `python3Packages` over `python3.pkgs` due to issues with splicing/cross-compilation.
