From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tkinter-gl: init at 1.0
Date: Mon, 02 Jun 2025 18:24:37 +0000
Message-ID: <413285.rc2121865154@nixpkgs.nixlore.dev>
In-Reply-To: <413285.patch.23fc3c4e5ad3@nixpkgs.nixlore.dev>
References: <413285@nixpkgs.nixlore.dev> <413285.patch.23fc3c4e5ad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413285#discussion_r2121865154
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tkinter-gl/default.nix b/pkgs/development/python-modules/tkinter-gl/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  build-system = [ setuptools-scm ];
> +
> +  dependencies = [ tkinter ];
> +
> +  pythonImportsCheck = [ "tkinter_gl" ];
> +
> +  meta = {
> +    description = "Base class for GL rendering surfaces in tkinter.";

```suggestion
    description = "Base class for GL rendering surfaces in tkinter";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
