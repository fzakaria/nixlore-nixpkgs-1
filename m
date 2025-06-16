From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] naja: 0-unstable-2025-01-13 -> 0.1.16; libdwarf-lite: drop
Date: Mon, 16 Jun 2025 12:59:57 +0000
Message-ID: <417226.rc2149954137@nixpkgs.nixlore.dev>
In-Reply-To: <417226.rc2149917641@nixpkgs.nixlore.dev>
References: <417226@nixpkgs.nixlore.dev> <417226.rc2149917641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417226#discussion_r2149954137
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/naja/package.nix b/pkgs/by-name/na/naja/package.nix
> @@ -92,4 +91,4 @@ stdenv.mkDerivation {
>      mainProgram = "naja_edit";
>      platforms = lib.platforms.all;

I think it's an issue with the sandbox because it build fine when it's disabled for `x86_64-darwin`.
