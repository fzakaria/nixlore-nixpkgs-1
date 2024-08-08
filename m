From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.wsgi-intercept: refactor
Date: Thu, 08 Aug 2024 16:15:06 +0000
Message-ID: <333241.rc1709856598@nixpkgs.nixlore.dev>
In-Reply-To: <333241.patch.db6ba9c29cb2@nixpkgs.nixlore.dev>
References: <333241@nixpkgs.nixlore.dev> <333241.patch.db6ba9c29cb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333241#discussion_r1709856598
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wsgi-intercept/default.nix b/pkgs/development/python-modules/wsgi-intercept/default.nix
> @@ -14,15 +14,15 @@
> [...]
>    src = fetchPypi {
>      pname = "wsgi_intercept";
>      inherit version;
> -    hash = "sha256-daA+HQHdtCAC+1a4Ss0qeo7OJe/dIGREoTqfH7z6k0w=";
> +    hash = "sha256-eb1sY5qxH36r5dGK2aIPYu6CocQ1EkqHbP/YA49sJME=";
>    };
>  
>    nativeBuildInputs = [ setuptools ];

```suggestion
  build-system = [ setuptools ];
```
