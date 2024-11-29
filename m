From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Builds abcde with patches for single track CDs and genre 255 issues
Date: Fri, 29 Nov 2024 23:04:34 +0000
Message-ID: <278150.rc1863984082@nixpkgs.nixlore.dev>
In-Reply-To: <278150.patch.738102e96204@nixpkgs.nixlore.dev>
References: <278150@nixpkgs.nixlore.dev> <278150.patch.738102e96204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278150#discussion_r1863984082
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/abcde/default.nix b/pkgs/applications/audio/abcde/default.nix
> @@ -1,16 +1,23 @@
>  { lib, stdenv, fetchurl, libcdio-paranoia, cddiscid, wget, which, vorbis-tools, id3v2, eyeD3
>  , lame, flac, glyr
>  , perlPackages
> +, fetchFromGitHub
>  , makeWrapper }:
>  
> -let version = "2.9.3";
> +let version = "2.9.4pr4";

```suggestion
let version = "2.9.3-unstable-2023-04-23";
```
Is the nixpkgs convention. Sorry for the late review.
