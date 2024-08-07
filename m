From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-oracle: init at 22
Date: Wed, 07 Aug 2024 19:53:37 +0000
Message-ID: <321026.rc1707785727@nixpkgs.nixlore.dev>
In-Reply-To: <321026.patch.fb911fa0a52b@nixpkgs.nixlore.dev>
References: <321026@nixpkgs.nixlore.dev> <321026.patch.fb911fa0a52b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321026#discussion_r1707785727
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix b/pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix
> @@ -0,0 +1,42 @@
> [...]
> +  "22" = {
> +    "hashes" = {
> +      "aarch64-linux" = {
> +        sha256 = "d303d30c10764feaab076efe79019df3c981b0487fcac3df7a5313f76f61040e";
> +        url = "https://download.oracle.com/graalvm/22/archive/graalvm-jdk-22_linux-aarch64_bin.tar.gz";
> +      };
> +      "x86_64-linux" = {
> +        sha256 = "d1860b5b7588310e70b259c891156f6d0cbc34d0d1feec3b37169ed2a415f3c3";

I think these hashes are correct, I calculated them with nix-prefetch-url but I need to double check.
