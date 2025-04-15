From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] navidrome: 0.55.1 -> 0.55.2
Date: Tue, 15 Apr 2025 06:05:22 +0000
Message-ID: <396367.rc2043695456@nixpkgs.nixlore.dev>
In-Reply-To: <396367.patch.b6872a5bc9fc@nixpkgs.nixlore.dev>
References: <396367@nixpkgs.nixlore.dev> <396367.patch.b6872a5bc9fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396367#discussion_r2043695456
X-GitHub-Login: antonmosich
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

Is there a reason Go needs to be pinned to 1.24? In the documentation I only found a requirement on Go 1.22+, so using `buildGoModule` could suffice.
