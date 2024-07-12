From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk_12_3: init at 12.3
Date: Fri, 12 Jul 2024 03:21:33 +0000
Message-ID: <326406.rc1675075845@nixpkgs.nixlore.dev>
In-Reply-To: <326406.rc1674948821@nixpkgs.nixlore.dev>
References: <326406@nixpkgs.nixlore.dev> <326406.rc1674948821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326406#discussion_r1675075845
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-12.3/libSystem.nix b/pkgs/os-specific/darwin/apple-sdk-12.3/libSystem.nix
> @@ -0,0 +1,99 @@
> +{
> +  buildPackages,
> +  darwin-stubs,
> +  stdenvNoCC,
> +}:
> +
> +stdenvNoCC.mkDerivation {

> i see. so the sum of all of the derivations is less than the stubs then?

The way the SDK is currently set up, packages only download the frameworks they need.
