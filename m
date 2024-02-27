From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsclient-commands: init at unstable-2023-09-22
Date: Tue, 27 Feb 2024 08:53:16 +0000
Message-ID: <276376.rc1503862753@nixpkgs.nixlore.dev>
In-Reply-To: <276376.rc1438889139@nixpkgs.nixlore.dev>
References: <276376@nixpkgs.nixlore.dev> <276376.rc1438889139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276376#discussion_r1503862753
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emacsclient-commands/package.nix b/pkgs/by-name/em/emacsclient-commands/package.nix
> @@ -0,0 +1,28 @@
> +{ pkgs, lib, stdenv, fetchFromGitHub, buildGoModule, runCommandLocal }:
> +
> +buildGoModule rec {
> +  pname = "emacsclient-commands";
> +  version = "0.0.0-unstable-2023-09-22";

For future reference - the current convention is `0-unstable-DATE` if there are no releases/tags
