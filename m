From: "omarcresp" <omarcresp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zelda64recomp: init at 1.2.2
Date: Tue, 04 Mar 2025 01:06:10 +0000
Message-ID: <313013.rc1978449689@nixpkgs.nixlore.dev>
In-Reply-To: <313013.rc1721042321@nixpkgs.nixlore.dev>
References: <313013@nixpkgs.nixlore.dev> <313013.rc1721042321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313013#discussion_r1978449689
X-GitHub-Login: omarcresp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zelda64recomp/package.nix b/pkgs/by-name/ze/zelda64recomp/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +  wrapGAppsHook3,
> +  z64decompress,
> +}:
> +
> +let
> +
> +  baseRom = requireFile {
> +    name = "mm.us.rev1.rom.z64";

if you still need it feel free to mail me
