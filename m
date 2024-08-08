From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.django-anymail: 11.0.1 -> 11.1
Date: Thu, 08 Aug 2024 14:41:05 +0000
Message-ID: <333136.rc1709664295@nixpkgs.nixlore.dev>
In-Reply-To: <333136.patch.fa29eae245b7@nixpkgs.nixlore.dev>
References: <333136@nixpkgs.nixlore.dev> <333136.patch.fa29eae245b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333136#discussion_r1709664295
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-anymail/default.nix b/pkgs/development/python-modules/django-anymail/default.nix
> @@ -24,7 +24,7 @@ buildPythonPackage rec {
>      owner = "anymail";
>      repo = "django-anymail";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-tCGohY/vwdKKOqhFGLJqX+kyl0n3XUJToJMErICGjEw=";
> +    hash = "sha256-gJrGrezaRY0htS+ouNj1sOBR7jMYvQC1oqn/smzExtc=";
>    };
>  
>    nativeBuildInputs = [ hatchling ];

```suggestion
  build-system = [ hatchling ];
```
