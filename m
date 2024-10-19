From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloneit: init at 0-unstable-2024-06-28
Date: Sat, 19 Oct 2024 19:16:40 +0000
Message-ID: <333218.rc1807455605@nixpkgs.nixlore.dev>
In-Reply-To: <333218.patch.cc7dc5869665@nixpkgs.nixlore.dev>
References: <333218@nixpkgs.nixlore.dev> <333218.patch.cc7dc5869665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333218#discussion_r1807455605
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloneit/package.nix b/pkgs/by-name/cl/cloneit/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = "6198556e810d964cc5938c446ef42fc21b55fe0b";
> +    sha256 = "sha256-RP0/kquAlSwRMeB6cjvS5JB9qfdkT8IKLVxaxrmzJ+0=";
> +  };
> +
> +  cargoHash = "sha256-XXcqmDPEQUm4YBqY5+06X55ym3o3RqE7fNSiR4n+iyc=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ];

```suggestion

  buildInputs = [ openssl ];

  strictDeps = true;
```
