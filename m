From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chrpath: 0.16 -> 0.17
Date: Mon, 07 Oct 2024 19:42:50 +0000
Message-ID: <346921.rc1790780863@nixpkgs.nixlore.dev>
In-Reply-To: <346921.rc1790217283@nixpkgs.nixlore.dev>
References: <346921@nixpkgs.nixlore.dev> <346921.rc1790217283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346921#discussion_r1790780863
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/chrpath/default.nix b/pkgs/development/tools/misc/chrpath/default.nix
> @@ -17,7 +21,7 @@ stdenv.mkDerivation rec {
>        binary. The rpath, or runpath if it is present, is where the runtime
>        linker should look for the libraries needed for a program.
>      '';
> -    homepage = "https://tracker.debian.org/pkg/chrpath";
> +    homepage = "https://codeberg.org/pere/chrpath";
>      license = licenses.gpl2;

I'm not sure what upstream uses. Their README says "GPL" (unversioned), but points to a COPYING file which is GPLv2. And the GPLv2 text explains that

> If the Program does not specify a version number of
this License, you may choose any version ever published by the Free Software
Foundation.

So on one hand they don't specify the license version, which implies gpl2Plus, but on the other they refer to the GPLv2 text, which implies gpl2Only.
