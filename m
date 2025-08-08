From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymodbustcp: init at 0.3.0
Date: Fri, 08 Aug 2025 19:07:15 +0000
Message-ID: <424357.rc2263807916@nixpkgs.nixlore.dev>
In-Reply-To: <424357.patch.4858fca241bb@nixpkgs.nixlore.dev>
References: <424357@nixpkgs.nixlore.dev> <424357.patch.4858fca241bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424357#discussion_r2263807916
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymodbustcp/default.nix b/pkgs/development/python-modules/pymodbustcp/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [ "pyModbusTCP" ];
> +
> +  meta = {
> +    description = "A simple Modbus/TCP client library for Python";

```suggestion
    description = "Modbus/TCP client library for Python";
```
Not start with the definite or an indefinite article.
Avoid subjective language.
