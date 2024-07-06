From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add postgresql wal2json test
Date: Sat, 06 Jul 2024 11:58:14 +0000
Message-ID: <315095.rc1667356052@nixpkgs.nixlore.dev>
In-Reply-To: <315095.rc1627140821@nixpkgs.nixlore.dev>
References: <315095@nixpkgs.nixlore.dev> <315095.rc1627140821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315095#discussion_r1667356052
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-wal2json.nix b/nixos/tests/postgresql-wal2json.nix
> @@ -0,0 +1,53 @@
> [...]
> +  makeTestAttribute = name:
> +  {
> +    inherit name;
> +    value = makePostgresqlWal2jsonTest pkgs."${name}";
> +  };
> +
> +  makePostgresqlWal2jsonTest = postgresqlPackage: let
> +  in makeTest {

Thank you!
