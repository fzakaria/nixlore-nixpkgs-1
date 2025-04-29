From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcat: init at 0.2.8
Date: Tue, 29 Apr 2025 00:27:57 +0000
Message-ID: <402539.rc2065120719@nixpkgs.nixlore.dev>
In-Reply-To: <402539.rc2063824284@nixpkgs.nixlore.dev>
References: <402539@nixpkgs.nixlore.dev> <402539.rc2063824284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402539#discussion_r2065120719
X-GitHub-Login: 0xda157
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

fyi we shouldn't be nitpicking on this until 24.11 support is dropped, see https://github.com/NixOS/nixpkgs/pull/402152#issuecomment-2832684377
