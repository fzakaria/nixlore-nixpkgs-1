From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrgb: 0.9 -> 1.0rc1
Date: Fri, 28 Feb 2025 17:38:15 +0000
Message-ID: <381881.rc1975795740@nixpkgs.nixlore.dev>
In-Reply-To: <381881.rc1955711854@nixpkgs.nixlore.dev>
References: <381881@nixpkgs.nixlore.dev> <381881.rc1955711854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381881#discussion_r1975795740
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrgb/package.nix b/pkgs/by-name/op/openrgb/package.nix
> @@ -14,13 +14,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "openrgb";
> -  version = "0.9";
> +  version = "0.9-unstable-2025-02-13";

> I know very well that 1.0 is not yet planned

From what I can see in that screenshot it seems like the opposite is true.  There's even a [release candidate](https://gitlab.com/CalcProgrammer1/OpenRGB/-/releases/release_candidate_1.0rc1) now.

A message on the discord channel confirms this:

> OpenRGB Release Candidate 1.0rc1 has been released!  This is the first preview build for the upcoming official 1.0 release. The goal is to let people play with this rc release and see if there are any last minute bugs to be fixed before the official release.

Sorry, but as the maintainer I'm making the decision to wait for the imminent release. It's been two years, we can wait a few more weeks.
