From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] command-not-found: disable by default, simplify, document
Date: Tue, 17 Jun 2025 12:15:49 +0000
Message-ID: <416425.rc2152114342@nixpkgs.nixlore.dev>
In-Reply-To: <416425.rc2149876817@nixpkgs.nixlore.dev>
References: <416425@nixpkgs.nixlore.dev> <416425.rc2149876817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416425#discussion_r2152114342
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix
> @@ -33,10 +33,16 @@ in
>  
>      enable = lib.mkOption {
>        type = lib.types.bool;
> -      default = true;
> +      default = false;

OK, makes sense
