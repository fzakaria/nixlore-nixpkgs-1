From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovi-tool: init at 2.2.0
Date: Mon, 10 Mar 2025 19:43:33 +0000
Message-ID: <383196.rc1987917148@nixpkgs.nixlore.dev>
In-Reply-To: <383196@nixpkgs.nixlore.dev>
References: <383196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383196#discussion_r1987917148
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovi_tool/package.nix b/pkgs/by-name/do/dovi_tool/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  rustPlatform,
> +  pkg-config,
> +  fontconfig,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "dovi_tool";

The package (and thus the source file) should be named `dovi-tool`.
