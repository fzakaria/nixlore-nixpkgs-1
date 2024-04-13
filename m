From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscalesd: init at 0.3.0
Date: Sat, 13 Apr 2024 22:22:53 +0000
Message-ID: <303911.rc1564287566@nixpkgs.nixlore.dev>
In-Reply-To: <303911.rc1564282259@nixpkgs.nixlore.dev>
References: <303911@nixpkgs.nixlore.dev> <303911.rc1564282259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303911#discussion_r1564287566
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailscalesd/package.nix b/pkgs/by-name/ta/tailscalesd/package.nix
> @@ -0,0 +1,27 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub
> +}:
> +
> +buildGoModule rec {

using rec here is fine.
