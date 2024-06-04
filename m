From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix mkEnableOption usage
Date: Tue, 04 Jun 2024 23:21:34 +0000
Message-ID: <316977.rc1626738671@nixpkgs.nixlore.dev>
In-Reply-To: <316977.patch.7d8742da87c1@nixpkgs.nixlore.dev>
References: <316977@nixpkgs.nixlore.dev> <316977.patch.7d8742da87c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316977#discussion_r1626738671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/suwayomi-server.nix b/nixos/modules/services/web-apps/suwayomi-server.nix
> @@ -72,7 +72,7 @@ in
>                };
>  
>                basicAuthEnabled = mkEnableOption ''
> -                Add basic access authentication to Suwayomi-Server.
> +                adding basic access authentication to Suwayomi-Server.

```suggestion
                basic access authentication to Suwayomi-Server.
```
``Wether to enable adding`` sounds strange to me
