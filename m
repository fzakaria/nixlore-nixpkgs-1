From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.fakeredis: 2.26.1 -> 2.26.2
Date: Wed, 01 Jan 2025 04:32:16 +0000
Message-ID: <367207.rc1900319915@nixpkgs.nixlore.dev>
In-Reply-To: <367207.patch.a41de3ac5346@nixpkgs.nixlore.dev>
References: <367207@nixpkgs.nixlore.dev> <367207.patch.a41de3ac5346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367207#discussion_r1900319915
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fakeredis/default.nix b/pkgs/development/python-modules/fakeredis/default.nix
> @@ -18,16 +18,16 @@
>  
>  buildPythonPackage rec {
>    pname = "fakeredis";
> -  version = "2.26.1";
> +  version = "2.26.2";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
