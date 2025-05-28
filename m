From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: 0.25.1 -> 0.26.0, update nixos module and test accordingly
Date: Wed, 28 May 2025 14:20:28 +0000
Message-ID: <407644.rc2112046472@nixpkgs.nixlore.dev>
In-Reply-To: <407644.rc2112045731@nixpkgs.nixlore.dev>
References: <407644@nixpkgs.nixlore.dev> <407644.rc2112045731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407644#discussion_r2112046472
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/headscale/default.nix b/pkgs/servers/headscale/default.nix
> @@ -1,6 +1,6 @@
>  {
>    lib,
> -  buildGoModule,
> +  buildGo124Module,

It was still overwritten in all packages to 1.23, so we can just drop that
