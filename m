From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.nilearn: 0.10.2 -> 0.10.3
Date: Thu, 07 Mar 2024 16:44:31 +0000
Message-ID: <285156.rc1516496936@nixpkgs.nixlore.dev>
In-Reply-To: <285156.patch.0b8ba08f4a7f@nixpkgs.nixlore.dev>
References: <285156@nixpkgs.nixlore.dev> <285156.patch.0b8ba08f4a7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285156#discussion_r1516496936
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nilearn/default.nix b/pkgs/development/python-modules/nilearn/default.nix
> @@ -17,14 +17,14 @@
>  
>  buildPythonPackage rec {
>    pname = "nilearn";
> -  version = "0.10.2";
> +  version = "0.10.3";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
