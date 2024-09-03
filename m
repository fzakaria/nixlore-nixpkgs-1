From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.cask: use melpaBuild
Date: Tue, 03 Sep 2024 18:21:17 +0000
Message-ID: <338010.rc1742488996@nixpkgs.nixlore.dev>
In-Reply-To: <338010.rc1741460741@nixpkgs.nixlore.dev>
References: <338010@nixpkgs.nixlore.dev> <338010.rc1741460741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338010#discussion_r1742488996
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
> @@ -1,30 +1,42 @@
> [...]
>  
> -  nativeBuildInputs = [ emacs ];
> -  buildInputs = [
> -    bash
> -    python3
> -  ]
> -  ++ (with emacs.pkgs; [
> +  packageRequires = [

Afaicr I take them from (older?) Cask file: https://github.com/cask/cask/blob/master/Cask
