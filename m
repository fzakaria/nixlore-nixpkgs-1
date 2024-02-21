From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-audit: 0.18.3 -> 0.19.0
Date: Wed, 21 Feb 2024 04:54:12 +0000
Message-ID: <290190.rc1496909766@nixpkgs.nixlore.dev>
In-Reply-To: <290190.rc1496606667@nixpkgs.nixlore.dev>
References: <290190@nixpkgs.nixlore.dev> <290190.rc1496606667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290190#discussion_r1496909766
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16871,6 +16871,7 @@ with pkgs;
>    cargo-apk = callPackage ../development/tools/rust/cargo-apk { };
>    cargo-audit = callPackage ../development/tools/rust/cargo-audit {
>      inherit (darwin.apple_sdk.frameworks) Security;
> +    inherit (darwin.apple_sdk.frameworks) SystemConfiguration;

Ohh that's nicer, fixed it :+1:
