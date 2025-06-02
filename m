From: "naggie" <naggie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dsnet: init at 0.8.1, nixos/dsnet: init
Date: Mon, 02 Jun 2025 17:59:00 +0000
Message-ID: <408421.rc2121819486@nixpkgs.nixlore.dev>
In-Reply-To: <408421.rc2120944604@nixpkgs.nixlore.dev>
References: <408421@nixpkgs.nixlore.dev> <408421.rc2120944604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408421#discussion_r2121819486
X-GitHub-Login: naggie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dsnet/package.nix b/pkgs/by-name/ds/dsnet/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    "-s"
> +    "-X github.com/naggie/dsnet.VERSION=${finalAttrs.version}"
> +    "-X github.com/naggie/dsnet.GIT_COMMIT=v${finalAttrs.src.tag}"
> +  ];
> +
> +  meta = {
> +    description = "Fast command to manage a centralised Wireguard VPN";
> +    homepage = "https://github.com/naggie/dsnet";

Cool, added thanks
