From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lasso: fix build with gcc14
Date: Sun, 18 May 2025 17:15:23 +0000
Message-ID: <407938.rc2094581146@nixpkgs.nixlore.dev>
In-Reply-To: <407938.patch.37385d91928f@nixpkgs.nixlore.dev>
References: <407938@nixpkgs.nixlore.dev> <407938.patch.37385d91928f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407938#discussion_r2094581146
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lasso/package.nix b/pkgs/by-name/la/lasso/package.nix
> @@ -32,6 +32,15 @@ stdenv.mkDerivation rec {
>        url = "https://git.entrouvert.org/entrouvert/lasso/commit/ffaddeb015a61db3e52c391de00430107a23e2f1.patch";
>        hash = "sha256-D2npxpIuR/KrNYiKO3KXCvHEb/XVXUKIP0HQUd+w56k=";
>      })
> +    # Fix GCC 14 implicit declaration of function
> +    ./fix-gcc14-implicit-function-declaration.diff
> +    # Fix GCC 14 incompatible pointer
> +    ./fix-gcc14-incompatible-pointer.diff

Could you add a description of where these came from? Then we're good to go I think.
