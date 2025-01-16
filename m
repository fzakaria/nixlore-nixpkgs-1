From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: 4.10.2 -> 4.10.3
Date: Thu, 16 Jan 2025 14:18:25 +0000
Message-ID: <371819.rc1918642471@nixpkgs.nixlore.dev>
In-Reply-To: <371819.patch.ea2ecb7b18f6@nixpkgs.nixlore.dev>
References: <371819@nixpkgs.nixlore.dev> <371819.patch.ea2ecb7b18f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371819#discussion_r1918642471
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

As per https://github.com/NixOS/nixpkgs/pull/370758#issuecomment-2592682435, this should have been
```
{ electron = electron_33; };
```
