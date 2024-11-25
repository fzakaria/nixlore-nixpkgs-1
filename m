From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitra: Init at 3.9.0
Date: Mon, 25 Nov 2024 20:51:44 +0000
Message-ID: <356298.rc1857330938@nixpkgs.nixlore.dev>
In-Reply-To: <356298.patch.8f6ebec4dd22@nixpkgs.nixlore.dev>
References: <356298@nixpkgs.nixlore.dev> <356298.patch.8f6ebec4dd22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356298#discussion_r1857330938
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mitra/package.nix b/pkgs/by-name/mi/mitra/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  cargoLock = {
> +    lockFile = "${src.outPath}/Cargo.lock";
> +    outputHashes = {
> +      "monero-rpc-0.4.0" = "sha256-1+BcVdOLwZ2m/xNMv82WQWlQ1uvrvusVyBiM/5hx20Q=";
> +      "postgres_query-0.3.3" = "sha256-62yQpnOHUY/a6dU+6HXotxMgvlOLRJ6D0CN1HXCXfg4=";
> +      "serde_qs-0.13.0" = "sha256-Q41qtmgdggi+Txyd6neL0IwT2owF10OiPyhBXfwQbug=";
> +    };
> +  };

Please check whether you can use the new fetcher added in #349360.
