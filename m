From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tabby: 0.11.0 -> 0.14.0
Date: Tue, 08 Oct 2024 18:36:25 +0000
Message-ID: <334179.rc1792336929@nixpkgs.nixlore.dev>
In-Reply-To: <334179.patch.a1e8d2499c51@nixpkgs.nixlore.dev>
References: <334179@nixpkgs.nixlore.dev> <334179.patch.a1e8d2499c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334179#discussion_r1792336929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tabby.nix b/nixos/modules/services/misc/tabby.nix
> @@ -113,34 +98,16 @@ in
>            > https://tabby.tabbyml.com/docs/configuration#usage-collection
>          '';
>        };
> -
> -      indexInterval = lib.mkOption {

same here
