From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tickr: init at 0.7.1
Date: Tue, 14 May 2024 10:25:01 +0000
Message-ID: <311602.rc1599775697@nixpkgs.nixlore.dev>
In-Reply-To: <311602.patch.5a2e0c314b6f@nixpkgs.nixlore.dev>
References: <311602@nixpkgs.nixlore.dev> <311602.patch.5a2e0c314b6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311602#discussion_r1599775697
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tickr/package.nix b/pkgs/by-name/ti/tickr/package.nix
> @@ -0,0 +1,71 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +
> +, fribidi
> +, gnutls
> +, gtk2

This PR may not be merged because we are already actively removing gtk2 packages.
