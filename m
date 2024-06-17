From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] railway-wallet: init at 5.17.0
Date: Mon, 17 Jun 2024 02:21:30 +0000
Message-ID: <320395.rc1642076417@nixpkgs.nixlore.dev>
In-Reply-To: <320395.rc1642071826@nixpkgs.nixlore.dev>
References: <320395@nixpkgs.nixlore.dev> <320395.rc1642071826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320395#discussion_r1642076417
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/railway-wallet-bin/package.nix b/pkgs/by-name/ra/railway-wallet-bin/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "5.16.9";
> +
> +  src = fetchurl {
> +    url = "https://github.com/Railway-Wallet/Railway-Wallet/releases/download/v${version}/Railway-linux-x86_64.AppImage";
> +    hash = "sha256-UI/eJoQFtWzP/vMumJVp8BRylmUqRMTdbAJpFYDzsh8=";
> +  };
> +
> +  meta = with lib; {

Resolved in https://github.com/NixOS/nixpkgs/pull/320395/commits/0eccf2dee2ec9270e6be5a1551970fc8577ad585
