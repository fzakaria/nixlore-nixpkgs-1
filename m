From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-screenshot: init at unstable-2023-11-08
Date: Tue, 26 Dec 2023 23:18:46 +0000
Message-ID: <266367.rc1436641772@nixpkgs.nixlore.dev>
In-Reply-To: <266367.rc1436632093@nixpkgs.nixlore.dev>
References: <266367@nixpkgs.nixlore.dev> <266367.rc1436632093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266367#discussion_r1436641772
X-GitHub-Login: nyabinary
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

We do, since rustPlatform doesn't support git cargo dependencies yet (someone should probably get on that, though)
