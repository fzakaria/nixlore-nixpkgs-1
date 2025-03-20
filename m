From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinfoil-cli: init at 0.0.11
Date: Thu, 20 Mar 2025 16:40:31 +0000
Message-ID: <391189.rc2006049982@nixpkgs.nixlore.dev>
In-Reply-To: <391189.patch.2268e64beeb4@nixpkgs.nixlore.dev>
References: <391189@nixpkgs.nixlore.dev> <391189.patch.2268e64beeb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391189#discussion_r2006049982
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinfoil-cli/package.nix b/pkgs/by-name/ti/tinfoil-cli/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "tinfoil-cli";
> +    rev = "v${version}";
> +    hash = "sha256-rd1aD6M593mRL2hCxZe7cS8PXiYBma2E6AG7oaLjfJs=";
> +  };
> +
> +  vendorHash = "sha256-PGtifBDWDws/EVwgvjlzV49Xlcb1eO0HQEMDu3srbYY=";
> +
> +  doCheck = false;

why? add a reason or enable them please.
