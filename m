From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.simplebayes: drop nose dependency
Date: Fri, 26 Jul 2024 16:38:13 +0000
Message-ID: <330018.rc1693333640@nixpkgs.nixlore.dev>
In-Reply-To: <330018.patch.261ccc198feb@nixpkgs.nixlore.dev>
References: <330018@nixpkgs.nixlore.dev> <330018.patch.261ccc198feb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330018#discussion_r1693333640
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simplebayes/default.nix b/pkgs/development/python-modules/simplebayes/default.nix
> @@ -22,16 +22,14 @@ buildPythonPackage {
>    };
>  
>    nativeCheckInputs = [
> -    nose
>      mock
> +    unittestCheckHook

See https://github.com/NixOS/nixpkgs/pull/330001#discussion_r1693332883. (This is still an improvement, though.)
