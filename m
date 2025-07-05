From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.cassandra_4: add back, nixosTests.cassandra: add
Date: Sat, 05 Jul 2025 06:47:30 +0000
Message-ID: <422624.rc2186890846@nixpkgs.nixlore.dev>
In-Reply-To: <422624.rc2186885769@nixpkgs.nixlore.dev>
References: <422624@nixpkgs.nixlore.dev> <422624.rc2186885769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422624#discussion_r2186890846
X-GitHub-Login: Prince213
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

We can keep this, it's harmless.  Also, we would want to test the latest version by default.
