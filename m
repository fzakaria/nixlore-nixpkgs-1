From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: 2025.3.2 -> 2025.3.3
Date: Fri, 14 Mar 2025 17:35:55 +0000
Message-ID: <389799.rc1996002040@nixpkgs.nixlore.dev>
In-Reply-To: <389799.patch.4195d3baf333@nixpkgs.nixlore.dev>
References: <389799@nixpkgs.nixlore.dev> <389799.patch.4195d3baf333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389799#discussion_r1996002040
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/velbus-aio/default.nix b/pkgs/development/python-modules/velbus-aio/default.nix
> @@ -14,7 +14,7 @@
>  
>  buildPythonPackage rec {
>    pname = "velbus-aio";
> -  version = "2025.3.0";
> +  version = "2025.3.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
