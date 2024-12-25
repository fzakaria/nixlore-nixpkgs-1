From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic-browser: init at 0.3.1
Date: Wed, 25 Dec 2024 01:53:09 +0000
Message-ID: <348387.rc1897039149@nixpkgs.nixlore.dev>
In-Reply-To: <348387.patch.b1e76d4f1b4f@nixpkgs.nixlore.dev>
References: <348387@nixpkgs.nixlore.dev> <348387.patch.b1e76d4f1b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348387#discussion_r1897039149
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restic-browser/package.nix b/pkgs/by-name/re/restic-browser/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "tauri-plugin-window-state-0.1.1" = "sha256-Mf2/cnKotd751ZcSHfiSLNe2nxBfo4dMBdoCwQhe7yI=";
> +    };
> +  };

This should be using cargoVendor to avoid committing the big lock files.
