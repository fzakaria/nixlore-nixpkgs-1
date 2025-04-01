From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode: init at 0.5.3
Date: Tue, 01 Apr 2025 22:08:24 +0000
Message-ID: <394565.rc2023741178@nixpkgs.nixlore.dev>
In-Reply-To: <394565.patch.13778a233053@nixpkgs.nixlore.dev>
References: <394565@nixpkgs.nixlore.dev> <394565.patch.13778a233053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394565#discussion_r2023741178
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-language-pack/default.nix b/pkgs/development/python-modules/tree-sitter-language-pack/default.nix
> @@ -45,9 +47,13 @@ buildPythonPackage {
> [...]
>  
> +  # No tests in the pypi archive
> +  doCheck = false;
> +
>    meta = {
> -    description = "Comprehensive collection of tree-sitter languages";
> -    homepage = "https://github.com/Goldziher/tree-sitter-language-pack/";
> +    description = "Tree-sitter language pack";

I like their description more.
