From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zipline: init module
Date: Sun, 12 Jan 2025 20:45:52 +0000
Message-ID: <370878.rc1912533450@nixpkgs.nixlore.dev>
In-Reply-To: <370878.patch.c48390017c1f@nixpkgs.nixlore.dev>
References: <370878@nixpkgs.nixlore.dev> <370878.patch.c48390017c1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370878#discussion_r1912533450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zipline/package.nix b/pkgs/by-name/zi/zipline/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +    openssl
> +  ];
> +
> +  NEXT_TELEMETRY_DISABLED = "1";
> +  YARN_ENABLE_TELEMETRY = "0";
> +
> +  FFMPEG_BIN = lib.getExe ffmpeg;
> +  PRISMA_SCHEMA_ENGINE_BINARY = lib.getExe' prisma-engines "schema-engine";

Would be cool if we could dedupe those with the ones below somehow
