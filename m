From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cue2pops: modernize derivation; add missing license & update to `0-unstable-2023-01-15`
Date: Mon, 08 Jul 2024 13:48:42 +0000
Message-ID: <325547.rc1668672447@nixpkgs.nixlore.dev>
In-Reply-To: <325547.patch.4f4550011445@nixpkgs.nixlore.dev>
References: <325547@nixpkgs.nixlore.dev> <325547.patch.4f4550011445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325547#discussion_r1668672447
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/cue2pops/default.nix b/pkgs/tools/cd-dvd/cue2pops/default.nix
> @@ -5,29 +5,30 @@
> [...]
>  
> -  meta = with lib; {
> +  meta = {
>      description = "Convert CUE to ISO suitable to POPStarter";
>      homepage = "https://github.com/makefu/cue2pops-linux";
> -    maintainers = with maintainers; [ AndersonTorres ];
> -    platforms = platforms.all;
> +    license = lib.licenses.unfree;

https://github.com/ErikAndren/cue2pops-mac/issues/2

> License is very unclear. I cannot recall where I got the source from. Likely some forum post somewhere. Sorry

`unfree` it is 🙃
