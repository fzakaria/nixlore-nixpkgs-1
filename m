From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fusesoc: Updated to 2.4.3
Date: Wed, 24 Sep 2025 10:53:23 +0000
Message-ID: <419605.rc2375373309@nixpkgs.nixlore.dev>
In-Reply-To: <419605.patch.b0663c156750@nixpkgs.nixlore.dev>
References: <419605@nixpkgs.nixlore.dev> <419605.patch.b0663c156750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419605#discussion_r2375373309
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/fusesoc/default.nix b/pkgs/tools/package-management/fusesoc/default.nix
> @@ -2,26 +2,27 @@
> [...]
>    };
>  
> +  patches = [ ./fusesoc-without-jsonschema2md.patch ];
> +
> +  pyproject = true;
>    nativeBuildInputs = [ setuptools-scm ];
>  
>    propagatedBuildInputs = [

```suggestion
  dependencies = [
```
