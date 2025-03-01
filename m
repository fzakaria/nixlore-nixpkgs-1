From: "magistau" <magistau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dillo: refactor
Date: Sat, 01 Mar 2025 15:19:54 +0000
Message-ID: <379276.rc1976436762@nixpkgs.nixlore.dev>
In-Reply-To: <379276.rc1960839656@nixpkgs.nixlore.dev>
References: <379276@nixpkgs.nixlore.dev> <379276.rc1960839656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379276#discussion_r1976436762
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dillo/package.nix b/pkgs/by-name/di/dillo/package.nix
> @@ -88,6 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
>      mainProgram = "dillo";
>      maintainers = with lib.maintainers; [ AndersonTorres ];

done
