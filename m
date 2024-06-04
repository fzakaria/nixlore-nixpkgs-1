From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix mkEnableOption usage
Date: Tue, 04 Jun 2024 23:33:02 +0000
Message-ID: <316977.rc1626744548@nixpkgs.nixlore.dev>
In-Reply-To: <316977.rc1626738917@nixpkgs.nixlore.dev>
References: <316977@nixpkgs.nixlore.dev> <316977.rc1626738917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316977#discussion_r1626744548
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pretix.nix b/nixos/modules/services/web-apps/pretix.nix
> @@ -63,7 +63,7 @@ in
>    };
>  
>    options.services.pretix = {
> -    enable = mkEnableOption "Pretix, a ticket shop application for conferences, festivals, concerts, etc.";
> +    enable = mkEnableOption "Pretix, a ticket shop application for conferences, festivals, concerts, etc";

You never double up periods, so this change is fine.
