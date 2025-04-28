From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steampipePackages.steampipe-plugin-kubernetes: init at 0.29.0
Date: Mon, 28 Apr 2025 05:44:34 +0000
Message-ID: <352780.rc2062923369@nixpkgs.nixlore.dev>
In-Reply-To: <352780.patch.37a6f3f1ae1b@nixpkgs.nixlore.dev>
References: <352780@nixpkgs.nixlore.dev> <352780.patch.37a6f3f1ae1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352780#discussion_r2062923369
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/steampipe-packages/steampipe-plugin-kubernetes/default.nix b/pkgs/tools/misc/steampipe-packages/steampipe-plugin-kubernetes/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +  lib,
> +  nix-update-script,
> +  steampipe,
> +}:
> +
> +buildGoModule rec {

suggestion: buildGoModule supports finalAttrs pattern now, so you can avoid the expensive `rec` if you want to.
