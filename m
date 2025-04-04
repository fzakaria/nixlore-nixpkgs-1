From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luau-lsp: init at 1.45.0
Date: Fri, 04 Apr 2025 10:46:07 +0000
Message-ID: <395892.rc2028574786@nixpkgs.nixlore.dev>
In-Reply-To: <395892.patch.3ac12307ee22@nixpkgs.nixlore.dev>
References: <395892@nixpkgs.nixlore.dev> <395892.patch.3ac12307ee22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395892#discussion_r2028574786
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luau-lsp/package.nix b/pkgs/by-name/lu/luau-lsp/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "luau-lsp";
> +  version = "1.42.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "JohnnyMorganz";
> +    repo = "luau-lsp";
> +    rev = finalAttrs.version;

I think you can use `tag` instead of `rev` here
