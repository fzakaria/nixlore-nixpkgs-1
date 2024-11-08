From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icloudpd: 1.24.0 -> 1.24.3
Date: Fri, 08 Nov 2024 20:13:45 +0000
Message-ID: <353782.rc1835012799@nixpkgs.nixlore.dev>
In-Reply-To: <353782.patch.d711d8fbed8b@nixpkgs.nixlore.dev>
References: <353782@nixpkgs.nixlore.dev> <353782.patch.d711d8fbed8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353782#discussion_r1835012799
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/srp/default.nix b/pkgs/development/python-modules/srp/default.nix
> @@ -8,14 +8,14 @@
>  
>  buildPythonPackage rec {
>    pname = "srp";
> -  version = "1.0.21";
> +  version = "1.0.22";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
