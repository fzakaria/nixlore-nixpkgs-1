From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pv-migrate: use tag in src, do not use src in other places
Date: Mon, 30 Dec 2024 20:51:44 +0000
Message-ID: <368244.rc1899785623@nixpkgs.nixlore.dev>
In-Reply-To: <368244.rc1899360519@nixpkgs.nixlore.dev>
References: <368244@nixpkgs.nixlore.dev> <368244.rc1899360519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368244#discussion_r1899785623
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pv/pv-migrate/package.nix b/pkgs/by-name/pv/pv-migrate/package.nix
> @@ -39,12 +39,12 @@ buildGoModule rec {
>        --zsh <($out/bin/pv-migrate completion zsh)
>    '';
> 
> -  meta = with lib; {
> -    description = "CLI tool to easily migrate Kubernetes persistent volumes";
> +  meta = {
>      mainProgram = "pv-migrate";

That's for sure, but I think it"s more common at the bottom.
Anyway, this is not a big deal.
