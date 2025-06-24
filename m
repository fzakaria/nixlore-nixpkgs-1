From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bink-player: init at 2025.05
Date: Tue, 24 Jun 2025 22:55:45 +0000
Message-ID: <417387.rc2165084812@nixpkgs.nixlore.dev>
In-Reply-To: <417387.patch.a476a98b1221@nixpkgs.nixlore.dev>
References: <417387@nixpkgs.nixlore.dev> <417387.patch.a476a98b1221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417387#discussion_r2165084812
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bink-player/package.nix b/pkgs/by-name/bi/bink-player/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "bink-player";
> +  version = "2025.05";
> +
> +  src = fetchurl {
> +    url = "https://www.radgametools.com/down/Bink/BinkLinuxPlayer.7z";

> They don't seem to offer versioned downloads, just latest. I am not sure how to approach this with the nix versioning, so I just took the version the binary reported

This is not reproducible at all. On Nixpkgs, we usually use web archive (Wayback Machine) to get a permalink in this type of cases.
