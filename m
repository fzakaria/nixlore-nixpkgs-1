From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] shiori: 1.5.5 -> 1.7.0
Date: Sun, 30 Jun 2024 10:50:08 +0000
Message-ID: <307123.rc1660153152@nixpkgs.nixlore.dev>
In-Reply-To: <307123.patch.0b7f2a2cdae4@nixpkgs.nixlore.dev>
References: <307123@nixpkgs.nixlore.dev> <307123.patch.0b7f2a2cdae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307123#discussion_r1660153152
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/shiori.nix b/nixos/tests/shiori.nix
> @@ -1,80 +1,79 @@
> -import ./make-test-python.nix ({ pkgs, lib, ...}:
> +import ./make-test-python.nix ({ pkgs, lib, ... }:

In future please separate formatting commits from commits that changes stuff to speed up the review process.
