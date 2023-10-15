From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki-sync-server: init at 2.1.66
Date: Sun, 15 Oct 2023 07:58:36 +0000
Message-ID: <261166.rc1359806570@nixpkgs.nixlore.dev>
In-Reply-To: <261166.patch.c305510073b8@nixpkgs.nixlore.dev>
References: <261166@nixpkgs.nixlore.dev> <261166.patch.c305510073b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261166#discussion_r1359806570
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/sync-server.nix b/pkgs/games/anki/sync-server.nix
> @@ -0,0 +1,31 @@
> +{ lib, runCommand, fetchFromGitHub, rustPlatform, anki
> +, protobuf, openssl, pkg-config }:
> +
> +let
> +  pname = "anki-sync-server";
> +in rustPlatform.buildRustPackage {
> +  inherit pname;

```suggestion
rustPlatform.buildRustPackage {
  pname = "anki-sync-server";
```
