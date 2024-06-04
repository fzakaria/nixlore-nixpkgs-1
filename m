From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix mkEnableOption usage
Date: Tue, 04 Jun 2024 23:22:07 +0000
Message-ID: <316977.rc1626738917@nixpkgs.nixlore.dev>
In-Reply-To: <316977.patch.7d8742da87c1@nixpkgs.nixlore.dev>
References: <316977@nixpkgs.nixlore.dev> <316977.patch.7d8742da87c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316977#discussion_r1626738917
X-GitHub-Login: SuperSandro2000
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

That could be correct because the first dot belongs to etc not sure if you omit it anyway
