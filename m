From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pygithub: 2.3.0 -> 2.4.0
Date: Wed, 11 Sep 2024 14:51:33 +0000
Message-ID: <337484.rc1754830400@nixpkgs.nixlore.dev>
In-Reply-To: <337484.patch.401b6a2b142f@nixpkgs.nixlore.dev>
References: <337484@nixpkgs.nixlore.dev> <337484.patch.401b6a2b142f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337484#discussion_r1754830400
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygithub/default.nix b/pkgs/development/python-modules/pygithub/default.nix
> @@ -15,7 +15,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pygithub";
> -  version = "2.3.0";
> +  version = "2.4.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
