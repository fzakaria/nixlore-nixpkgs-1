From: "jasanfarah" <jasanfarah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kamal-proxy: init at 0.9.1
Date: Thu, 03 Jul 2025 14:22:28 +0000
Message-ID: <415043.rc2182926954@nixpkgs.nixlore.dev>
In-Reply-To: <415043.rc2167229751@nixpkgs.nixlore.dev>
References: <415043@nixpkgs.nixlore.dev> <415043.rc2167229751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415043#discussion_r2182926954
X-GitHub-Login: jasanfarah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kamal-proxy/package.nix b/pkgs/by-name/ka/kamal-proxy/package.nix
> @@ -0,0 +1,38 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule rec {

Added! 

Thank you
