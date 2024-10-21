From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pymumble: 1.6.1 -> unstable-2024-10-2
Date: Mon, 21 Oct 2024 14:53:13 +0000
Message-ID: <350131.rc1808983158@nixpkgs.nixlore.dev>
In-Reply-To: <350131.rc1808276673@nixpkgs.nixlore.dev>
References: <350131@nixpkgs.nixlore.dev> <350131.rc1808276673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350131#discussion_r1808983158
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymumble/default.nix b/pkgs/development/python-modules/pymumble/default.nix
> @@ -9,26 +9,20 @@
> [...]
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage {
>    pname = "pymumble";
> -  version = "1.6.1"; # Don't upgrade to 1.7, version was yanked
> +  version = "unstable-2024-10-20";
>    format = "setuptools";

Done, thank you! I switched to `pyproject = true` since it falls back to setuptools.
