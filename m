From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbtpl: init at 1.1.0
Date: Mon, 07 Jul 2025 05:34:09 +0000
Message-ID: <422607.rc2189010410@nixpkgs.nixlore.dev>
In-Reply-To: <422607.patch.1febde0e97a5@nixpkgs.nixlore.dev>
References: <422607@nixpkgs.nixlore.dev> <422607.patch.1febde0e97a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422607#discussion_r2189010410
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbtpl/package.nix b/pkgs/by-name/db/dbtpl/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Command line tool to generate idiomatic Go code for SQL databases supporting PostgreSQL, MySQL, SQLite, Oracle, and Microsoft SQL Server";
> +    homepage = "https://github.com/xo/dbtpl";
> +    changelog = "https://github.com/xo/dbtpl/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/xo/dbtpl/releases/tag/v${finalAttrs.version}";
```
