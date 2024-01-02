From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-screenshot: init at unstable-2023-11-08
Date: Tue, 02 Jan 2024 20:40:44 +0000
Message-ID: <266367.rc1439800725@nixpkgs.nixlore.dev>
In-Reply-To: <266367.rc1436632093@nixpkgs.nixlore.dev>
References: <266367@nixpkgs.nixlore.dev> <266367.rc1436632093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266367#discussion_r1439800725
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-screenshot/package.nix b/pkgs/by-name/co/cosmic-screenshot/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    repo = pname;
> +    rev = "b413a7128ddcdfb3c63e84bdade5c5b90b163a9a";
> +    hash = "sha256-SDxBBhmnqNDX95Rb7QiI46sAxrfodB5tSq8AbXAU480=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +  };

but wouldn't we have an attrset of crates with hash here if git dependencies would be used?
