From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.uuid: init at v1.2.1
Date: Sat, 30 Nov 2024 09:27:49 +0000
Message-ID: <360352.rc1864183493@nixpkgs.nixlore.dev>
In-Reply-To: <360352.patch.a9f1795e90f9@nixpkgs.nixlore.dev>
References: <360352@nixpkgs.nixlore.dev> <360352.patch.a9f1795e90f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360352#discussion_r1864183493
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/uuid/default.nix b/pkgs/development/php-packages/uuid/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildPecl {
> +  inherit version;
> +  pname = "uuid";
> +
> +  src = fetchFromGitHub {
> +    owner = "php";
> +    repo = "pecl-networking-uuid";
> +    rev = version;

```suggestion
    rev = "refs/tags/${version}";
```
