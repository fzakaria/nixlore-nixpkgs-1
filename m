From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serie: init at 0.1.0
Date: Mon, 29 Jul 2024 21:34:00 +0000
Message-ID: <330843.rc1695992256@nixpkgs.nixlore.dev>
In-Reply-To: <330843.patch.948120925e5f@nixpkgs.nixlore.dev>
References: <330843@nixpkgs.nixlore.dev> <330843.patch.948120925e5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330843#discussion_r1695992256
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serie/package.nix b/pkgs/by-name/se/serie/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "serie";
> +    rev = "v${version}";
> +    hash = "sha256-81DXu5SSL5TWtnIDBWCWlatRtEL00h4vOnRA0HuTInQ=";
> +  };
> +
> +  cargoHash = "sha256-Vx3UGsWvudW33CFGU8rS+QCANxG7aXBf0zkYJxcUVps=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ CoreGraphics ]);

Sorry, looks like it also needs `AppKit`!
