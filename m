From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.cassandra_4: add back, nixosTests.cassandra: add
Date: Sat, 05 Jul 2025 06:43:09 +0000
Message-ID: <422624.rc2186885769@nixpkgs.nixlore.dev>
In-Reply-To: <422624.patch.d0cf026275ec@nixpkgs.nixlore.dev>
References: <422624@nixpkgs.nixlore.dev> <422624.patch.d0cf026275ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422624#discussion_r2186885769
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cassandra.nix b/nixos/tests/cassandra.nix
> @@ -1,7 +1,7 @@
>  {
>    pkgs,
>    lib,
> -  getPackage ? pkgs: pkgs.cassandra_4,
> +  getPackage ? pkgs: pkgs.cassandra,

Just remove the default value?
