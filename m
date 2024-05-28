From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add postgresql wal2json test
Date: Tue, 28 May 2024 11:11:49 +0000
Message-ID: <315095.rc1617038534@nixpkgs.nixlore.dev>
In-Reply-To: <315095.rc1616377110@nixpkgs.nixlore.dev>
References: <315095@nixpkgs.nixlore.dev> <315095.rc1616377110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315095#discussion_r1617038534
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-wal2json.nix b/nixos/tests/postgresql-wal2json.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +with pkgs.lib;
> +
> +let
> +  makeTest = import ./make-test-python.nix;
> +  makePostgresqlWal2jsonTest = subTestName: postgresqlPackage: let
> +  in makeTest {
> +    name = "postgresql-wa2json-${subTestName}";

Fixed, thanks!
