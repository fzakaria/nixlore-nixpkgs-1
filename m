From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fahrplan: init at 1.1.2
Date: Sun, 20 Oct 2024 03:19:47 +0000
Message-ID: <349904.rc1807593509@nixpkgs.nixlore.dev>
In-Reply-To: <349904.patch.8a82b78f5872@nixpkgs.nixlore.dev>
References: <349904@nixpkgs.nixlore.dev> <349904.patch.8a82b78f5872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349904#discussion_r1807593509
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fahrplan/package.nix b/pkgs/by-name/fa/fahrplan/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  owner = "dbrgn";
> +  version = "1.1.2";
> +in python3.pkgs.buildPythonApplication {
> +  inherit pname version;
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    inherit owner;

```suggestion
    owner = "dbrgn";
```
