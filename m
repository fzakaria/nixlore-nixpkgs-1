From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chrpath: 0.16 -> 0.17
Date: Tue, 08 Oct 2024 08:07:32 +0000
Message-ID: <346921.rc1791401458@nixpkgs.nixlore.dev>
In-Reply-To: <346921.rc1790217283@nixpkgs.nixlore.dev>
References: <346921@nixpkgs.nixlore.dev> <346921.rc1790217283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346921#discussion_r1791401458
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

I asked upstream: https://codeberg.org/pere/chrpath/issues/1
