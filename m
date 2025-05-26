From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.meep: 1.30.0 -> 1.30.1
Date: Mon, 26 May 2025 11:24:38 +0000
Message-ID: <410577.rc2107123003@nixpkgs.nixlore.dev>
In-Reply-To: <410577.rc2106065036@nixpkgs.nixlore.dev>
References: <410577@nixpkgs.nixlore.dev> <410577.rc2106065036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410577#discussion_r2107123003
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meep/default.nix b/pkgs/development/python-modules/meep/default.nix
> @@ -35,13 +35,13 @@ assert !lapack.isILP64;
> [...]
>  buildPythonPackage rec {
>    pname = "meep";
> -  version = "1.30.0";
> +  version = "1.30.1";
>  
>    src = fetchFromGitHub {
>      owner = "NanoComp";
>      repo = pname;

No problem, I did not mean that _you_ should fix it. I can fix it, but it is out of scope for this PR.
