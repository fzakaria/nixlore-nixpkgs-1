From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Electron updates
Date: Thu, 07 Dec 2023 11:43:44 +0000
Message-ID: <271677.rc1418837789@nixpkgs.nixlore.dev>
In-Reply-To: <271677.rc1417189161@nixpkgs.nixlore.dev>
References: <271677@nixpkgs.nixlore.dev> <271677.rc1417189161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271677#discussion_r1418837789
X-GitHub-Login: SuperSandro2000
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

Then they changed this again. I've just recently updated all the dates in endoflife.date with the information available. https://github.com/endoflife-date/endoflife.date/commit/a274819d8b69e3fb7f27881c4388cced5c8adf16

> It would not be built by hydra anyways, since it is EOL and thus marked as insecure

This is garbage. We must stop doing this. Just because something is EOL we cannot gate all the people not using it and requiring them to buy very good PCs.

This also breaks bitwarden desktop client. The ecosystem is just not as fast as electron updates and EOLs their software and there is not much we can do about this if we want to be able to use electron software.
