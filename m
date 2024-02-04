From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add avisynth support
Date: Sun, 04 Feb 2024 14:20:18 +0000
Message-ID: <286255.rc1477330782@nixpkgs.nixlore.dev>
In-Reply-To: <286255.rc1477305977@nixpkgs.nixlore.dev>
References: <286255@nixpkgs.nixlore.dev> <286255.rc1477305977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286255#discussion_r1477330782
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avisynthplus/package.nix b/pkgs/by-name/av/avisynthplus/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  fetchFromGitHub,
> +  cmake,
> +  gitUpdater,
> +  fetchpatch,
> +}:
> +
> +stdenv.mkDerivation (
> +  finalAttrs: {

yeah the rfc formatter did that.
