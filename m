From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpv: 0.39.0 -> 0.40.0
Date: Fri, 28 Mar 2025 09:42:31 +0000
Message-ID: <393399.rc2018254836@nixpkgs.nixlore.dev>
In-Reply-To: <393399.patch.a55c3c56539d@nixpkgs.nixlore.dev>
References: <393399@nixpkgs.nixlore.dev> <393399.patch.a55c3c56539d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393399#discussion_r2018254836
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -309,6 +309,7 @@ stdenv.mkDerivation (finalAttrs: {
>        fpletz
>        globin
>        ma27
> +      SchweGELBin

Please, move this in yet another commit: `mpv: add SchGELBin to maintainers`.
