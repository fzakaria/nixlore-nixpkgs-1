From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unity-test: refactor, add configuration options, pkg-config output, and check phase
Date: Sun, 29 Jun 2025 09:37:08 +0000
Message-ID: <388787.rc2173679266@nixpkgs.nixlore.dev>
In-Reply-To: <388787.patch.c811cf1dbb96@nixpkgs.nixlore.dev>
References: <388787@nixpkgs.nixlore.dev> <388787.patch.c811cf1dbb96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388787#discussion_r2173679266
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/iniparser/package.nix b/pkgs/by-name/in/iniparser/package.nix
> @@ -23,53 +25,52 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-z10S9ODLprd7CbL5Ecgh7H4eOwTetYwFXiWBUm6fIr4=";

`rev =` -> `tag =`
