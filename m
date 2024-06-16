From: "DSeeLP" <DSeeLP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finamp: init at 0.9.8-beta
Date: Sun, 16 Jun 2024 14:51:28 +0000
Message-ID: <315139.rc1641887977@nixpkgs.nixlore.dev>
In-Reply-To: <315139.rc1641434838@nixpkgs.nixlore.dev>
References: <315139@nixpkgs.nixlore.dev> <315139.rc1641434838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315139#discussion_r1641887977
X-GitHub-Login: DSeeLP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finamp/package.nix b/pkgs/by-name/fi/finamp/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    desktopName = "Finamp";
> +    genericName = "Music Player";
> +    exec = "finamp";
> +    icon = "finamp";
> +    startupWMClass = "finamp";
> +    comment = "An open source Jellyfin music player";
> +    categories = [
> +      "Audio"

I added `AudioVideo` to the categories.
[Flutter first tries `/etc/os-release` and falls back to `/usr/lib/os-release` if it doesn't exist.](https://github.com/flutter/flutter/blob/5187cab7bdd434ca74abb45895d17e9fa553678a/packages/flutter_tools/lib/src/base/os.dart#L321)
I noticed that during build `/etc` only contains `group`, `hosts` and `passwd`.
