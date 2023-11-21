From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xclicker: init at 1.5.0
Date: Tue, 21 Nov 2023 22:25:16 +0000
Message-ID: <269031.rc1401283305@nixpkgs.nixlore.dev>
In-Reply-To: <269031.patch.67dac3658925@nixpkgs.nixlore.dev>
References: <269031@nixpkgs.nixlore.dev> <269031.patch.67dac3658925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269031#discussion_r1401283305
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xclicker/package.nix b/pkgs/by-name/xc/xclicker/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    owner = "robiot";
> +    repo = "xclicker";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-3D49iMzCCT9Z2Pf5INHYFZusG0BQI7La7lLaSVM/4mc=";
> +  };
> +
> +  # Change to fetchpatch after it's been upstreamed
> +  patches = [ ./fix-malloc-size.patch ];

suggestion: A URL to the upstream PR might be useful in the comment.
