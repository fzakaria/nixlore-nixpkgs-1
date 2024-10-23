From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.deepdiff: 7.0.1 -> 8.0.1
Date: Wed, 23 Oct 2024 06:09:18 +0000
Message-ID: <348567.rc1811936586@nixpkgs.nixlore.dev>
In-Reply-To: <348567.rc1811659426@nixpkgs.nixlore.dev>
References: <348567@nixpkgs.nixlore.dev> <348567.rc1811659426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348567#discussion_r1811936586
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepdiff/default.nix b/pkgs/development/python-modules/deepdiff/default.nix
> @@ -2,44 +2,60 @@
> [...]
> +  pyproject = true;
>  
>    disabled = pythonOlder "3.7";
>  
>    src = fetchFromGitHub {
>      owner = "seperman";
>      repo = "deepdiff";
>      rev = "refs/tags/${version}";

> until [seperman/deepdiff#497](https://github.com/seperman/deepdiff/issues/497) is resolved

Good idea, done :).
