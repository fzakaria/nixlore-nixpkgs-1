From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php84Extensions.decimal: init at 1.5.0
Date: Mon, 03 Feb 2025 15:54:11 +0000
Message-ID: <378564.rc1939627582@nixpkgs.nixlore.dev>
In-Reply-To: <378564.patch.36131981408c@nixpkgs.nixlore.dev>
References: <378564@nixpkgs.nixlore.dev> <378564.patch.36131981408c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378564#discussion_r1939627582
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/decimal/default.nix b/pkgs/development/php-packages/decimal/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  configureFlags = [ "--with-libmpdec-path=${mpdecimal}" ];
> +
> +  meta = {
> +    description = "Arbitrary-precision decimal arithmetic for PHP";
> +    homepage = "https://php-decimal.github.io";
> +    changelog = "https://pecl.php.net/package-changelog.php?package=decimal&release=${version}";
> +    license = lib.licenses.mit;
> +    broken = lib.versionOlder php.version "7.0";

```suggestion
```
