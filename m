From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oca-port: fix build
Date: Sun, 01 Jun 2025 14:16:26 +0000
Message-ID: <411174.rc2119188717@nixpkgs.nixlore.dev>
In-Reply-To: <411174.patch.72fd01a97dc9@nixpkgs.nixlore.dev>
References: <411174@nixpkgs.nixlore.dev> <411174.patch.72fd01a97dc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411174#discussion_r2119188717
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/giturlparse/default.nix b/pkgs/development/python-modules/giturlparse/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  pythonImportsCheck = [ "giturlparse" ];
> +
> +  meta = {
> +    description = "Lib to parse & rewrite git urls (supports GitHub, Bitbucket, Assembla ...)";

```suggestion
    description = "Parse & rewrite git urls (supports GitHub, Bitbucket, Assembla ...)";
```
