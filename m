From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Thu, 29 Aug 2024 21:01:47 +0000
Message-ID: <338264.rc1737186499@nixpkgs.nixlore.dev>
In-Reply-To: <338264.patch.cfae44ae9c90@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev> <338264.patch.cfae44ae9c90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#discussion_r1737186499
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17545,14 +17545,25 @@ with pkgs;
>    bazel_7 = darwin.apple_sdk_11_0.callPackage ../development/tools/build-managers/bazel/bazel_7 {
>      inherit (darwin) sigtool;
>      inherit (darwin.apple_sdk_11_0.frameworks) CoreFoundation CoreServices Foundation IOKit;
> -    buildJdk = jdk17_headless;
> -    runJdk = jdk17_headless;
> +    buildJdk = jdk21_headless;
> +    runJdk = jdk21_headless;

I should revert these
