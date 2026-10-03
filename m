From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Sat, 03 Oct 2026 16:59:14 +0000
Message-ID: <560397.rc4174028292@nixpkgs.nixlore.dev>
In-Reply-To: <560397.patch.861b2d9d6824@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev> <560397.patch.861b2d9d6824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#discussion_r4174028292
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261003165914.VzMvGZs0yrkWE53aC9MNButfH8LmMvYbOkTftAfbvKY@z>

> diff --git a/pkgs/by-name/su/suwayomi-webui/package.nix b/pkgs/by-name/su/suwayomi-webui/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  fetchFromGitHub,
> +  nodejs_24,
> +  pnpm_12,
> +  fetchPnpmDeps,
> +  pnpmConfigHook,
> +  nix-update-script,
> +
> +  nodejs ? nodejs_24,

Those two are noops, are nodejs and pnpm are defined.
