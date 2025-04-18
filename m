From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] navidrome: 0.55.1 -> 0.55.2
Date: Fri, 18 Apr 2025 14:41:08 +0000
Message-ID: <396367.rc2050724999@nixpkgs.nixlore.dev>
In-Reply-To: <396367.rc2043695456@nixpkgs.nixlore.dev>
References: <396367@nixpkgs.nixlore.dev> <396367.rc2043695456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396367#discussion_r2050724999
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

I've issued a PR to navidrome's docs to update the go requirement https://github.com/navidrome/website/pull/199
