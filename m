From: "NateEag" <NateEag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hfsutils: init at 3.2.6
Date: Wed, 15 Jan 2025 03:11:00 +0000
Message-ID: <357145.rc1915887228@nixpkgs.nixlore.dev>
In-Reply-To: <357145.rc1903395521@nixpkgs.nixlore.dev>
References: <357145@nixpkgs.nixlore.dev> <357145.rc1903395521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357145#discussion_r1915887228
X-GitHub-Login: NateEag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hf/hfsutils/package.nix b/pkgs/by-name/hf/hfsutils/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  meta = {
> +    description = "Utilities for working with HFS filesystems";
> +    longDescription = ''
> +      A set of utilities for interacting with Apple's MacOS-9-era filesystem, HFS.
> +      Useful for extracting data from classic MacOS CD-ROMs and HFS-formatted disk images.
> +    '';
> +    platforms = lib.platforms.linux;

I'm using my draft build on NixOS, so yes, Linux.

Ideally it would support both, but I don't have a development Mac at present.
