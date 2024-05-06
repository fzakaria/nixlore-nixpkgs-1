From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] the-powder-toy: 97.0.352 -> 98.2.365
Date: Mon, 06 May 2024 09:43:25 +0000
Message-ID: <308815.rc1590772988@nixpkgs.nixlore.dev>
In-Reply-To: <308815.patch.c211e655ef21@nixpkgs.nixlore.dev>
References: <308815@nixpkgs.nixlore.dev> <308815.patch.c211e655ef21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308815#discussion_r1590772988
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/the-powder-toy/package.nix b/pkgs/by-name/th/the-powder-toy/package.nix
> @@ -0,0 +1,75 @@
> +{ bzip2
> +, Cocoa ? darwin.apple_sdk.frameworks.Cocoa # all-packages.nix used to allow overriding Cocoa, this is fully backwards-compatible
> +, copyDesktopItems
> +, curl
> +, darwin
> +, fetchFromGitHub
> +, fetchpatch

```suggestion
, fetchFromGitHub
```
