From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrgb: 0.9 -> 1.0rc1
Date: Fri, 14 Feb 2025 09:58:23 +0000
Message-ID: <381881.rc1955872260@nixpkgs.nixlore.dev>
In-Reply-To: <381881.rc1955711854@nixpkgs.nixlore.dev>
References: <381881@nixpkgs.nixlore.dev> <381881.rc1955711854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381881#discussion_r1955872260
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

> PS: My PR is in the interest of users.
> I have no problem managing my apps on my side and supporting them on my version.
> I am not looking for confrontation on the subject and in no way to disturb you.

Neither am I, we are on the same side here :)

Sorry If my comments made it seem otherwise.

> But I am very very surprised by your answer.
> I have the impression that you are not aware of the gap in change that there has been in openRGB and I also deplore the fact that it does not make a release.

I'm aware. I use the software. I'm just voicing another perspective.

> But I think that users deserve to be given better hardware support.

And I think they deserve stability ;)

We don't set the default kernel to linuxPackages.latest after all, do we?
