From: "vancluever" <vancluever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xscreensaver: Add service module and suid wrapper patch
Date: Thu, 16 Nov 2023 03:24:24 +0000
Message-ID: <267697.rc1395106734@nixpkgs.nixlore.dev>
In-Reply-To: <267697.rc1394743015@nixpkgs.nixlore.dev>
References: <267697@nixpkgs.nixlore.dev> <267697.rc1394743015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267697#discussion_r1395106734
X-GitHub-Login: vancluever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/xscreensaver.nix b/nixos/tests/xscreensaver.nix
> @@ -0,0 +1,64 @@
> +import ./make-test-python.nix ({ pkgs, lib, ... }: {

Done! Also split out the package and the module while I was at it.
