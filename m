From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] navidrome: 0.55.1 -> 0.55.2
Date: Fri, 18 Apr 2025 14:38:41 +0000
Message-ID: <396367.rc2050719779@nixpkgs.nixlore.dev>
In-Reply-To: <396367.rc2043695456@nixpkgs.nixlore.dev>
References: <396367@nixpkgs.nixlore.dev> <396367.rc2043695456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396367#discussion_r2050719779
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/package.nix b/pkgs/by-name/na/navidrome/package.nix
> @@ -16,18 +16,18 @@
>    ffmpegSupport ? true,
>  }:
>  
> -buildGo123Module rec {
> +buildGo124Module rec {

@antonmosich the changelog mentions
> https://github.com/navidrome/navidrome/commit/b04647309f6a32a19716ba4a9b0c4796b308b7f9: chore(deps): upgrade to Go 1.24.1 (https://github.com/navidrome/navidrome/pull/3851) (@deluan)

and indeed the [`go.mod`](https://github.com/navidrome/navidrome/blob/v0.55.2/go.mod#L3) specifies 1.24.1 so I think we need this.
