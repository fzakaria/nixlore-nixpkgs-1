From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: lowercase symbolic link
Date: Sat, 14 Sep 2024 19:42:46 +0000
Message-ID: <341694.rc1759798326@nixpkgs.nixlore.dev>
In-Reply-To: <341694.rc1759797605@nixpkgs.nixlore.dev>
References: <341694@nixpkgs.nixlore.dev> <341694.rc1759797605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341694#discussion_r1759798326
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
> @@ -39,7 +40,7 @@ in stdenv.mkDerivation rec {
>    # don't remove runtime deps
>    dontPatchELF = true;
>  
> -  nativeBuildInputs = [ autoPatchelfHook wrapGAppsHook3 unzip ];
> +  nativeBuildInputs = [ autoPatchelfHook wrapGAppsHook3 unzip makeWrapper];

Info about why there's no `--run` for `makeBinaryWrapper` https://github.com/NixOS/nixpkgs/pull/124556#discussion_r760628535
