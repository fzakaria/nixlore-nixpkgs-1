From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Mon, 08 Jul 2024 15:41:24 +0000
Message-ID: <325541.rc1668877689@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1668790353@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1668790353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1668877689
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-fluent/fluent-syntax.nix b/pkgs/development/python-modules/python-fluent/fluent-syntax.nix
> @@ -0,0 +1,39 @@
> [...]
> +    rev = tag;
> +    hash = "sha256-nULngwBG/ebICRDi6HMHBdT+r/oq6tbDL7C1iMZpMsA=";
> +  };
> +in
> +buildPythonPackage {
> +  pname = "fluent-syntax";
> +  inherit version;
> +  format = "setuptools";

In that case, setting `pyproject = true` is actually OK:

https://github.com/NixOS/nixpkgs/blob/d41a79d80befd2d5f57d4964f31a8e50171437df/doc/languages-frameworks/python.section.md?plain=1#L167-L169
