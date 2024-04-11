From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg_7: add support for MPEG-5 EVC en/decoding
Date: Thu, 11 Apr 2024 12:29:27 +0000
Message-ID: <303165.rc1560948454@nixpkgs.nixlore.dev>
In-Reply-To: <303165.rc1560342093@nixpkgs.nixlore.dev>
References: <303165@nixpkgs.nixlore.dev> <303165.rc1560342093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303165#discussion_r1560948454
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xevd/package.nix b/pkgs/by-name/xe/xevd/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  stdenv,
> +  unstableGitUpdater,
> +  cmake,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "xevd";
> +  version = "0.4.1-unstable-2024-03-18";

Using the stable version now and applying patches needed for it to compile instead.
