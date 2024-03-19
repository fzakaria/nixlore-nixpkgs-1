From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cert-viewer: init at 0.9.0
Date: Tue, 19 Mar 2024 21:29:10 +0000
Message-ID: <295661.rc1531140427@nixpkgs.nixlore.dev>
In-Reply-To: <295661.patch.bad965b75de9@nixpkgs.nixlore.dev>
References: <295661@nixpkgs.nixlore.dev> <295661.patch.bad965b75de9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295661#discussion_r1531140427
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/cert-viewer/package.nix b/pkgs/by-name/ce/cert-viewer/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "cert-viewer";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-q4FLKH0ZA/79zLo7dt+CSOjfKyygTiQKSuungQTtue0=";
> +  };
> +
> +  vendorHash = "sha256-55zDUAe5s+03/OnDcK1DqmMUpFO2sBaVjEk6vbrHgzY=";
> +
> +  meta = with lib; {

Tips:

1. Remove `with lib;`
2. Add `meta.mainProgram`
3. Keep attributes sorted alphabetically
