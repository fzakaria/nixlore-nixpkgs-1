From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: build from source
Date: Sat, 15 Mar 2025 16:12:15 +0000
Message-ID: <369346.rc1997005772@nixpkgs.nixlore.dev>
In-Reply-To: <369346.rc1988138584@nixpkgs.nixlore.dev>
References: <369346@nixpkgs.nixlore.dev> <369346.rc1988138584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369346#discussion_r1997005772
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/anytype-heart/default.nix b/pkgs/by-name/an/anytype/anytype-heart/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    {
> +      # https://github.com/anyproto/anytype-heart/blob/f33a6b09e9e4e597f8ddf845fc4d6fe2ef335622/pkg/lib/localstore/ftsearch/ftsearchtantivy.go#L3
> +      x86_64-linux = "linux-amd64-musl";
> +      aarch64-linux = "linux-arm64-musl";
> +      x86_64-darwin = "darwin-amd64";
> +      aarch64-darwin = "darwin-arm64";
> +    }
> +    .${stdenv.hostPlatform.system};

Fixed in https://github.com/NixOS/nixpkgs/pull/390170.
