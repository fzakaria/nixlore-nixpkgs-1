From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] naja: 0-unstable-2025-01-13 -> 0.1.16; libdwarf-lite: drop
Date: Mon, 16 Jun 2025 12:41:01 +0000
Message-ID: <417226.rc2149917641@nixpkgs.nixlore.dev>
In-Reply-To: <417226.patch.2974885704e6@nixpkgs.nixlore.dev>
References: <417226@nixpkgs.nixlore.dev> <417226.patch.2974885704e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417226#discussion_r2149917641
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/naja/package.nix b/pkgs/by-name/na/naja/package.nix
> @@ -92,4 +91,4 @@ stdenv.mkDerivation {
>      mainProgram = "naja_edit";
>      platforms = lib.platforms.all;

Add a `badPlatforms` so users know x86_64-darwin is broken.
