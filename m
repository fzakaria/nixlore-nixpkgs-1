From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snmpd: init
Date: Sat, 02 Dec 2023 12:14:25 +0000
Message-ID: <271481.rc1412791054@nixpkgs.nixlore.dev>
In-Reply-To: <271481.patch.afdbb7a9c0c6@nixpkgs.nixlore.dev>
References: <271481@nixpkgs.nixlore.dev> <271481.patch.afdbb7a9c0c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271481#discussion_r1412791054
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/snmpd.nix b/nixos/tests/snmpd.nix
> @@ -0,0 +1,23 @@
> +import ./make-test-python.nix ({ pkgs, lib, ... }: {

Split tests in a separated commit.
