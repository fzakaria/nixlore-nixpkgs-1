From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitra: Init at 3.9.0
Date: Sun, 01 Dec 2024 10:55:08 +0000
Message-ID: <356298.rc1864822656@nixpkgs.nixlore.dev>
In-Reply-To: <356298.rc1857330938@nixpkgs.nixlore.dev>
References: <356298@nixpkgs.nixlore.dev> <356298.rc1857330938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356298#discussion_r1864822656
X-GitHub-Login: haruki7049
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

I didn't know this PR. Thank you!!
resolved: 8f6ebec4dd22acbdce6e70a2d15b74bacc31ee56
