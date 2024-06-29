From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: add OpenCL support
Date: Sat, 29 Jun 2024 13:52:50 +0000
Message-ID: <280482.rc1659829676@nixpkgs.nixlore.dev>
In-Reply-To: <280482.rc1659824289@nixpkgs.nixlore.dev>
References: <280482@nixpkgs.nixlore.dev> <280482.rc1659824289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280482#discussion_r1659829676
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/john/default.nix b/pkgs/tools/security/john/default.nix
> @@ -44,13 +62,42 @@ stdenv.mkDerivation rec {
> [...]
> +    nss
> +    nspr
> +    libkrb5
> +    gmp
> +    zlib
> +    libpcap
> +    re2
> +    opencl-headers

OK, done.
