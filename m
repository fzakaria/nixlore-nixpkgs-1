From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.line-profiler: 4.1.3 -> 4.2.0
Date: Wed, 01 Jan 2025 02:04:07 +0000
Message-ID: <361793.rc1900307856@nixpkgs.nixlore.dev>
In-Reply-To: <361793.patch.01a5cf08e5c4@nixpkgs.nixlore.dev>
References: <361793@nixpkgs.nixlore.dev> <361793.patch.01a5cf08e5c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361793#discussion_r1900307856
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/line-profiler/default.nix b/pkgs/development/python-modules/line-profiler/default.nix
> @@ -14,15 +14,15 @@
>  
>  buildPythonPackage rec {
>    pname = "line-profiler";
> -  version = "4.1.3";
> +  version = "4.2.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.6" || isPyPy;

```suggestion
  disabled = pythonOlder "3.8" || isPyPy;
```
