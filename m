From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bk: init at 0.6.0
Date: Sun, 12 Nov 2023 20:16:03 +0000
Message-ID: <266324.rc1390474879@nixpkgs.nixlore.dev>
In-Reply-To: <266324.patch.c772d9c64563@nixpkgs.nixlore.dev>
References: <266324@nixpkgs.nixlore.dev> <266324.patch.c772d9c64563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266324#discussion_r1390474879
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bk/bk/package.nix b/pkgs/by-name/bk/bk/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchCrate {
> +    inherit pname version;
> +    hash = "sha256-rSMvx/zUZqRRgj48TVVG7RwQT8e70m0kertRJysDY4Y=";
> +  };
> +
> +  cargoHash = "sha256-pE5loMwNMdHL3GODiw3kVVHj374hf3+vIDEYTqvx5WI=";
> +
> +  nativeBuildInputs = [ go-md2man installShellFiles pkg-config ];

Do we need `pkg-config` when we are not pulling in any other dependencies?
