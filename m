From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus: 3.2.0 -> 5.2.0
Date: Fri, 21 Mar 2025 11:47:23 +0000
Message-ID: <385730.rc2007417682@nixpkgs.nixlore.dev>
In-Reply-To: <385730.patch.e8598f846c64@nixpkgs.nixlore.dev>
References: <385730@nixpkgs.nixlore.dev> <385730.patch.e8598f846c64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385730#discussion_r2007417682
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xeus-zmq/package.nix b/pkgs/by-name/xe/xeus-zmq/package.nix
> @@ -29,7 +44,7 @@ clangStdenv.mkDerivation rec {
>      cppzmq
>      libuuid
>      openssl
> -    xeus
> +    xeus_3_2_0

I think `xeus-zmq` doesn't need xeus to be pinned to 3.2.0, at least it compiles successfully with 5.2.0
