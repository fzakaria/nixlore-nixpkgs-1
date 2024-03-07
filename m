From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Thu, 07 Mar 2024 06:02:17 +0000
Message-ID: <281192.rc1515590694@nixpkgs.nixlore.dev>
In-Reply-To: <281192.patch.6b97ba66a467@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev> <281192.patch.6b97ba66a467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#discussion_r1515590694
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pgvecto-rs.nix b/nixos/tests/pgvecto-rs.nix
> @@ -0,0 +1,76 @@
> [...]
> +      ('a fat dog sat on a mat and ate a fat rat', '[4, 5, 6]'),
> +      ('a thin cat sat on a mat and ate a thin rat', '[7, 8, 9]'),
> +      ('a thin dog sat on a mat and ate a thin rat', '[10, 11, 12]');
> +  '';
> +  make-postgresql-test = postgresql-name: postgresql-package: makeTest {
> +    name = postgresql-name;
> +    meta = with pkgs.lib.maintainers; {
> +      maintainers = [ typetetris ];

```suggestion
      maintainers = [ diogotcorreia ];
```
