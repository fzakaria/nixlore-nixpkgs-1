From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.keep: refactor
Date: Thu, 14 Nov 2024 09:39:01 +0000
Message-ID: <354697.rc1841872390@nixpkgs.nixlore.dev>
In-Reply-To: <354697.patch.35ab575cedec@nixpkgs.nixlore.dev>
References: <354697@nixpkgs.nixlore.dev> <354697.patch.35ab575cedec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354697#discussion_r1841872390
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keep/default.nix b/pkgs/development/python-modules/keep/default.nix
> @@ -25,7 +25,7 @@ buildPythonPackage rec {
>      click
>      pygithub
>      requests
> -    terminaltables
> +    terminaltables3

Do I understand correctly that this is the only change required to fix the build?

Much clearer now, thanks.
