From: "AminBhst" <AminBhst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brisk: init at 2.3.0
Date: Sat, 31 May 2025 11:54:46 +0000
Message-ID: <367627.rc2117747346@nixpkgs.nixlore.dev>
In-Reply-To: <367627.rc2116471180@nixpkgs.nixlore.dev>
References: <367627@nixpkgs.nixlore.dev> <367627.rc2116471180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367627#discussion_r2117747346
X-GitHub-Login: AminBhst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brisk/package.nix b/pkgs/by-name/br/brisk/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  lib,
> +  stdenv,
> +  flutter,
> +  fetchFromGitHub,
> +
> +  keybinder3,
> +  libayatana-appindicator,
> +

I'd like to add that ffmpeg isn't a necessary dependency. It's used to add subtitles to video streams and it's pretty much optional and for this niche feature only. The app won't break without it so it's arguable whether or not we should have it as a dependency. I'd let @pluiedev decide on that.
