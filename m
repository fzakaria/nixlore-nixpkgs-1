From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix mkEnableOption usage
Date: Tue, 04 Jun 2024 23:24:59 +0000
Message-ID: <316977.rc1626740436@nixpkgs.nixlore.dev>
In-Reply-To: <316977.patch.7d8742da87c1@nixpkgs.nixlore.dev>
References: <316977@nixpkgs.nixlore.dev> <316977.patch.7d8742da87c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316977#discussion_r1626740436
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/mandoc.nix b/nixos/modules/misc/mandoc.nix
> @@ -97,10 +97,10 @@ in
>                '';
>              };
>              output.fragment = lib.mkEnableOption ''
> -              Omit the <!DOCTYPE> declaration and the <html>, <head>, and <body>
> +              omitting the <!DOCTYPE> declaration and the <html>, <head>, and <body>

I think we should just drop mkEnableOption here. Wether to omit sounds better.
