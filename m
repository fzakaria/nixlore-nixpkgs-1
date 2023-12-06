From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Electron updates
Date: Wed, 06 Dec 2023 20:42:31 +0000
Message-ID: <271677.rc1417955849@nixpkgs.nixlore.dev>
In-Reply-To: <271677.rc1417189161@nixpkgs.nixlore.dev>
References: <271677@nixpkgs.nixlore.dev> <271677.rc1417189161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271677#discussion_r1417955849
X-GitHub-Login: dotlambda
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

According to https://endoflife.date/electron Electron 25 won't be EOL before January 2.
