From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] changeset: init at 2.27.10
Date: Mon, 25 Nov 2024 19:57:22 +0000
Message-ID: <355820.rc1857271538@nixpkgs.nixlore.dev>
In-Reply-To: <355820.r2459509461@nixpkgs.nixlore.dev>
References: <355820@nixpkgs.nixlore.dev> <355820.r2459509461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355820#discussion_r1857271538
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
> @@ -3,6 +3,9 @@
>  {lib, stdenv, nodejs, python2, pkgs, libtool, runCommand, writeTextFile, writeShellScript}:
>  
>  let
> +  # Workaround to cope with utillinux in Nixpkgs 20.09 and util-linux in Nixpkgs master

I think this was fixed a while ago. Please revert all changes to this file.
