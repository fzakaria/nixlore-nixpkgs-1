From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Electron updates
Date: Wed, 06 Dec 2023 21:09:22 +0000
Message-ID: <271677.rc1417980709@nixpkgs.nixlore.dev>
In-Reply-To: <271677.rc1417189161@nixpkgs.nixlore.dev>
References: <271677@nixpkgs.nixlore.dev> <271677.rc1417189161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271677#discussion_r1417980709
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18488,9 +18488,10 @@ with pkgs;
>    electron_22 = electron_22-bin;
>    electron_23 = electron_23-bin;
>    electron_24 = electron_24-bin;
> -  electron_25 = if lib.meta.availableOn stdenv.hostPlatform electron-source.electron_25 then electron-source.electron_25 else electron_25-bin;
> +  electron_25 = electron_25-bin;

Not according to [their documentation](https://www.electronjs.org/docs/latest/tutorial/electron-timelines#timeline).
