From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Mon, 08 Jul 2024 14:45:38 +0000
Message-ID: <325541.rc1668783047@nixpkgs.nixlore.dev>
In-Reply-To: <325541.patch.569192ccf7a7@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.patch.569192ccf7a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1668783047
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phply/default.nix b/pkgs/development/python-modules/phply/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "phply" ];
> +
> +  meta = with lib; {
> +    description = "Lexer and parser for PHP source implemented using PLY";
> +    homepage = "https://github.com/viraptor/phply";
> +    license = licenses.gpl2;

```suggestion
    license = licenses.bsd3;
```

https://github.com/viraptor/phply/blob/master/LICENSE looks more like BSD, I guess?
