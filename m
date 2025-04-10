From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bevy_skein: init at 0.1.4
Date: Thu, 10 Apr 2025 06:19:27 +0000
Message-ID: <396769.rc2036586408@nixpkgs.nixlore.dev>
In-Reply-To: <396769.rc2036130347@nixpkgs.nixlore.dev>
References: <396769@nixpkgs.nixlore.dev> <396769.rc2036130347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396769#discussion_r2036586408
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bevy_skein/package.nix b/pkgs/by-name/be/bevy_skein/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    owner = "rust-adventure";
> +    repo = "skein";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-pyO3/jMzlbjxv7XP9xtwR0KhXMmcQITzmBpDebP2d5Q=";
> +  };
> +  useFetchCargoVendor = true;
> +  # Use cargoHash instead of cargoSha256 (which is deprecated in newer Nixpkgs)
> +  cargoHash = "sha256-a9p3iR55izG0NBXKD9cAgzWkaBWQwiyZ/ifbbBIW1lw=";

I find this accusation outrageous. I build the files every time I change something.
