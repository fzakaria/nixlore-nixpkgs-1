From: "bakerboy448" <bakerboy448@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radarr: build from source
Date: Tue, 25 Feb 2025 17:01:36 +0000
Message-ID: <384974.rc1970195162@nixpkgs.nixlore.dev>
In-Reply-To: <384974.patch.01b810021c75@nixpkgs.nixlore.dev>
References: <384974@nixpkgs.nixlore.dev> <384974.patch.01b810021c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384974#discussion_r1970195162
X-GitHub-Login: bakerboy448
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radarr/package.nix b/pkgs/by-name/ra/radarr/package.nix
> @@ -0,0 +1,203 @@
> [...]
> +  python3Packages,
> +  nix,
> +  prefetch-yarn-deps,
> +  fetchpatch,
> +  applyPatches,
> +}:
> +let
> +  version = "5.19.2.9720";

custom builds from PR branches are not supported; do not fake the version number for custom builds especially of unreleased versions
