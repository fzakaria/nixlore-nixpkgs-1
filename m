From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: add OpenCL support
Date: Sat, 29 Jun 2024 13:49:08 +0000
Message-ID: <280482.rc1659828506@nixpkgs.nixlore.dev>
In-Reply-To: <280482.rc1659824289@nixpkgs.nixlore.dev>
References: <280482@nixpkgs.nixlore.dev> <280482.rc1659824289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280482#discussion_r1659828506
X-GitHub-Login: JohnRTitor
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

Squash the OpenCL commits.

It should be:
1. reformat
2. Add OpenCL support
