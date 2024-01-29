From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Mon, 29 Jan 2024 13:00:34 +0000
Message-ID: <283768.rc1469559999@nixpkgs.nixlore.dev>
In-Reply-To: <283768.patch.77e3a1e8bc14@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.patch.77e3a1e8bc14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1469559999
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netmaker-ui/package.nix b/pkgs/by-name/ne/netmaker-ui/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +, nix-update-script
> +, ...
> +}:
> +buildNpmPackage rec {
> +  pname = "netmaker-ui";
> +  version = "unstable-2024-01-26";
> +
> +  passthru.updateScript = nix-update-script {

passthru should be just before meta
