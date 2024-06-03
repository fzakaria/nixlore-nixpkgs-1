From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce 10.13 Libc
Date: Mon, 03 Jun 2024 14:48:34 +0000
Message-ID: <273012.rc1624595211@nixpkgs.nixlore.dev>
In-Reply-To: <273012.patch.a9470a52f144@nixpkgs.nixlore.dev>
References: <273012@nixpkgs.nixlore.dev> <273012.patch.a9470a52f144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273012#discussion_r1624595211
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libc/10.13.6.nix b/pkgs/os-specific/darwin/apple-source-releases/Libc/10.13.6.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  patches = [
> +    ./0001-Define-TARGET_OS_EMBEDDED-in-std-lib-io-if-not-defin.patch
> +  ];
> +
> +  installPhase = let Libc_old = fetchzip {
> +      url = "https://github.com/apple-oss-distributions/Libc/archive/refs/tags/Libc-997.90.3.tar.gz";
> +      hash = "sha256-B18RNO+Rai5XE52TKdJV7eknosTZ+bRERkiU12d/kPU=";

Fun fact: this is over a decade ago! https://github.com/apple-oss-distributions/Libc/releases/tag/Libc-997.90.3
