From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termsonic: init at 0-unstable-2024-02-02
Date: Wed, 01 May 2024 12:24:46 +0000
Message-ID: <306114.rc1586244701@nixpkgs.nixlore.dev>
In-Reply-To: <306114.patch.d88ebb821300@nixpkgs.nixlore.dev>
References: <306114@nixpkgs.nixlore.dev> <306114.patch.d88ebb821300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306114#discussion_r1586244701
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termsonic/package.nix b/pkgs/by-name/te/termsonic/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  buildGoModule,
> +  fetchzip,
> +  pkg-config,
> +  alsa-lib
> +}:
> +buildGoModule rec {
> +  name = "termsonic";
> +  version = "7a3aabee59e1a427aff755fc69759265ad9d0adc";

`0-unstable-2024-xx-yy`, See https://github.com/NixOS/nixpkgs/tree/master/pkgs#package-naming
