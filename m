From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Mon, 07 Sep 2026 01:18:20 +0000
Message-ID: <560397.rc3945908179@nixpkgs.nixlore.dev>
In-Reply-To: <560397.patch.861b2d9d6824@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev> <560397.patch.861b2d9d6824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#discussion_r3945908179
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260907011820.KEpQKoJC4rfBxMnpuH6ZE2Cw4Lhrc8YqmTBzm43M0_0@z>

> diff --git a/pkgs/by-name/su/suwayomi-webui/package.nix b/pkgs/by-name/su/suwayomi-webui/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  nodejs ? nodejs_24,
> +  pnpm ? pnpm_11,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "suwayomi-webui";
> +  version = "20260726.01";
> +  revision = "3379";

This was necessary for the sum afaik. Since we don't read it anywhere it's fine to remove it
