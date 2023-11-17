From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusbsio: Add darwin support
Date: Fri, 17 Nov 2023 14:18:37 +0000
Message-ID: <267466.rc1397382106@nixpkgs.nixlore.dev>
In-Reply-To: <267466.patch.c7aba8ab6069@nixpkgs.nixlore.dev>
References: <267466@nixpkgs.nixlore.dev> <267466.patch.c7aba8ab6069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267466#discussion_r1397382106
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libusbsio/default.nix b/pkgs/development/libraries/libusbsio/default.nix
> @@ -1,4 +1,11 @@
> [...]
> +, pkg-config
> +, libusb1
> +, systemdMinimal
> +, darwin
> +}:
>  let
>    binDirPrefix = if stdenv.isDarwin then "osx_" else "linux_";
>  in

Is this obsolete now?
