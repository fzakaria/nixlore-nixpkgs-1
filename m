From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 05 Feb 2024 18:35:14 +0000
Message-ID: <286522.rc1478718322@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1478601718@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1478601718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1478718322
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +    qt6Packages
> +    // frameworks
> +    // gear
> +    // plasma
> +    // {
> +      inherit sources;
> +
> +      mkKdeDerivation = self.callPackage (import ./lib/mk-kde-derivation.nix self) {};

No, because it needs to pass in `self`.
