From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp: Fix AVIF/HEIC support
Date: Sun, 15 Sep 2024 18:42:21 +0000
Message-ID: <341914.rc1760262448@nixpkgs.nixlore.dev>
In-Reply-To: <341914.rc1760209975@nixpkgs.nixlore.dev>
References: <341914@nixpkgs.nixlore.dev> <341914.rc1760209975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341914#discussion_r1760262448
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -85,6 +94,7 @@ in stdenv.mkDerivation (finalAttrs: {
>      gettext
>      makeWrapper
>      gtk-doc
> +    libxslt

If you built from git instead of tarball, that might be the problem. Probably better to include it for completeness but better do that in a separate commit.
