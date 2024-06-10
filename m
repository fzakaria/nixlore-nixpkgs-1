From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glrnvim: init at 1.4.0
Date: Mon, 10 Jun 2024 17:00:57 +0000
Message-ID: <317006.rc1633563793@nixpkgs.nixlore.dev>
In-Reply-To: <317006.rc1633436098@nixpkgs.nixlore.dev>
References: <317006@nixpkgs.nixlore.dev> <317006.rc1633436098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317006#discussion_r1633563793
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glrnvim/package.nix b/pkgs/by-name/gl/glrnvim/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "beeender";
> +    repo = "glrnvim";
> +    rev = "v${version}";
> +    sha256 = "sha256-n3t3s3fzmBGXRDydYxNJ13itKul8dyLNW6HP8Di4hY0=";
> +  };
> +
> +  cargoSha256 = "sha256-cHEse+pXwgPTL8GJyY4s1mhWXGTY8Fnn2rFpA5SNerY=";

fixed
