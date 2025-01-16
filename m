From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: 4.10.2 -> 4.10.3
Date: Thu, 16 Jan 2025 14:20:49 +0000
Message-ID: <371819.rc1918646306@nixpkgs.nixlore.dev>
In-Reply-To: <371819.patch.ea2ecb7b18f6@nixpkgs.nixlore.dev>
References: <371819@nixpkgs.nixlore.dev> <371819.patch.ea2ecb7b18f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371819#discussion_r1918646306
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15795,7 +15795,7 @@ with pkgs;
>  
>    webcamoid = libsForQt5.callPackage ../applications/video/webcamoid { };
>  
> -  webcord = callPackage ../by-name/we/webcord/package.nix { electron = electron_32; };
> +  webcord = callPackage ../by-name/we/webcord/package.nix { electron = electron; };
>  
>    webcord-vencord = callPackage ../by-name/we/webcord-vencord/package.nix { electron = electron_31; };

And the actual package flagged and affected by #370758 isn't `webcord`, it's `webcord-vendord`.

`webcord` was already at `electron_32`, which won't be EOL for another two months or so.

`webcord-vendord` on the other hand is still at `electron_31`.
