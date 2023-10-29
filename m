From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] (dlang-dfmt): (init at version v0.15.0)
Date: Sun, 29 Oct 2023 16:43:05 +0000
Message-ID: <264148.rc1375471118@nixpkgs.nixlore.dev>
In-Reply-To: <264148.patch.23a5aa7e44a0@nixpkgs.nixlore.dev>
References: <264148@nixpkgs.nixlore.dev> <264148.patch.23a5aa7e44a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264148#discussion_r1375471118
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dlang-dfmt/default.nix b/pkgs/development/tools/misc/dlang-dfmt/default.nix
> @@ -0,0 +1,2 @@
> +{ pkgs ? import <nixpkgs> { } }: pkgs.callPackage ./dfmt.nix { }

I think this file doesn't belong here. The file currently named `dfmt.nix` should be renamed to `default.nix`, and this can be deleted.
