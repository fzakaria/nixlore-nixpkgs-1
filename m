From: "louis-thevenet" <louis-thevenet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsmixer: init at 0.5.5
Date: Sun, 09 Mar 2025 16:01:54 +0000
Message-ID: <388391.rc1986358356@nixpkgs.nixlore.dev>
In-Reply-To: <388391.rc1986329575@nixpkgs.nixlore.dev>
References: <388391@nixpkgs.nixlore.dev> <388391.rc1986329575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388391#discussion_r1986358356
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsmixer/package.nix b/pkgs/by-name/rs/rsmixer/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-HvmX3GCMExkQ74OGiYsDlsNfJk+i258A5seNy3e+wCw=";
> +  };
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-AWrPjHzxS74nrzdC7OMsMPKe6YL8SLfYxBKqnksys/I=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ libpulseaudio ];
> +

The binary doesn't provide a way to get its version
