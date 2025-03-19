From: "izelnakri" <izelnakri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox-bridge: init at 1.6.1
Date: Wed, 19 Mar 2025 00:47:47 +0000
Message-ID: <387888.rc2002206595@nixpkgs.nixlore.dev>
In-Reply-To: <387888.rc2001887034@nixpkgs.nixlore.dev>
References: <387888@nixpkgs.nixlore.dev> <387888.rc2001887034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387888#discussion_r2002206595
X-GitHub-Login: izelnakri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitbox-bridge/package.nix b/pkgs/by-name/bi/bitbox-bridge/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  pkg-config,
> +  libudev-zero,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

@JohnRTitor could you refer me to the `finalAttrs pattern` you mention more specifically? 

I've found these links on the web but it is still NOT clear to me how I can achieve this here, perhaps you can provide a specimen?:

https://github.com/NixOS/nixpkgs/pull/194475
https://discourse.nixos.org/t/is-it-possible-to-override-cargosha256-in-buildrustpackage/4393/22
Merged PR: https://github.com/NixOS/nixpkgs/pull/234651

I'm still not sure how to implement this and there is no clear documentation it seems on what is being asked @JohnRTitor
