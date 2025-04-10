From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bevy_skein: init at 0.1.4
Date: Thu, 10 Apr 2025 21:43:42 +0000
Message-ID: <396769.rc2038383219@nixpkgs.nixlore.dev>
In-Reply-To: <396769.rc2036130347@nixpkgs.nixlore.dev>
References: <396769@nixpkgs.nixlore.dev> <396769.rc2036130347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396769#discussion_r2038383219
X-GitHub-Login: 0xda157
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

I you built it you would have noticed it was failing because the hash was wrong.
