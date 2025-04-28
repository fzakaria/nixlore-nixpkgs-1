From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcat: init at 0.2.8
Date: Mon, 28 Apr 2025 14:45:23 +0000
Message-ID: <402539.rc2063824284@nixpkgs.nixlore.dev>
In-Reply-To: <402539.patch.1d2776003776@nixpkgs.nixlore.dev>
References: <402539@nixpkgs.nixlore.dev> <402539.patch.1d2776003776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402539#discussion_r2063824284
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcat/package.nix b/pkgs/by-name/mc/mcat/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Skardyy";
> +    repo = "mcat";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-+wpcLf94FJhkufytKgVnRonivH9CVY/X0+bXx3Z8HKI=";
> +  };
> +
> +  useFetchCargoVendor = true;

This is default.
