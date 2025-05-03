From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pilot-link: unbreak on GCC 14
Date: Sat, 03 May 2025 09:58:57 +0000
Message-ID: <402369.rc2072363733@nixpkgs.nixlore.dev>
In-Reply-To: <402369.rc2072300975@nixpkgs.nixlore.dev>
References: <402369@nixpkgs.nixlore.dev> <402369.rc2072300975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402369#discussion_r2072363733
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pilot-link/package.nix b/pkgs/by-name/pi/pilot-link/package.nix
> @@ -20,7 +20,7 @@
>  
>  stdenv.mkDerivation {
>    pname = "pilot-link";
> -  version = "0.12.3-unstable-2022-09-26";
> +  version = "0.13.0-unstable-2022-09-26";
>  
>    src = fetchFromGitHub {
>      owner = "desrod";

```

[nix-shell:~/.cache/nixpkgs-review/pr-402369-1]$ jpilot -v

J-Pilot version 2.0.2
  Copyright (C) 1999-2014 by Judd Montgomery
  judd@jpilot.org, http://jpilot.org

J-Pilot comes with ABSOLUTELY NO WARRANTY; for details see the file
COPYING included with the source code, or in /usr/share/docs/jpilot/.

This program is free software; you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation; version 2 of the License.

Date compiled Jan  1 1980 00:00:00
Compiled with these options:
  Installed Path - /nix/store/nk78znp1ayz933m63qlq4r0wxz5n0w67-jpilot-2.0.2
  pilot-link version - 0.13.0
  USB support - yes
  Private record support - yes
  Datebk support - yes
  Plugin support - yes
  Manana support - yes
  NLS support (foreign languages) - yes
  GTK3 support - yes
``
