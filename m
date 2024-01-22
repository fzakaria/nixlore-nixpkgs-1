From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtt: init at 8
Date: Mon, 22 Jan 2024 00:29:42 +0000
Message-ID: <282706.rc1461240204@nixpkgs.nixlore.dev>
In-Reply-To: <282706.patch.849e69f86dc9@nixpkgs.nixlore.dev>
References: <282706@nixpkgs.nixlore.dev> <282706.patch.849e69f86dc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282706#discussion_r1461240204
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtt/package.nix b/pkgs/by-name/gt/gtt/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    alsa-lib
> +  ];
> +
> +  vendorHash = "sha256-5Uwi1apowHoUtvkSgmUV9WbfpVQFTqJ9GA2sRnC5nFw=";

Move this next to src
