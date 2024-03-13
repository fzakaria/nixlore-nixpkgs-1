From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.html2text: 2020.1.16 -> 2024.2.26
Date: Wed, 13 Mar 2024 03:03:14 +0000
Message-ID: <291998.rc1522427512@nixpkgs.nixlore.dev>
In-Reply-To: <291998.patch.b8efb2795cc6@nixpkgs.nixlore.dev>
References: <291998@nixpkgs.nixlore.dev> <291998.patch.b8efb2795cc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291998#discussion_r1522427512
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/html2text/default.nix b/pkgs/development/python-modules/html2text/default.nix
> @@ -7,15 +7,15 @@
> [...]
> -  version = "2020.1.16";
> +  version = "2024.2.26";
>    format = "setuptools";
>    disabled = pythonOlder "3.5";
>  
>    src = fetchFromGitHub {
>      owner = "Alir3z4";
>      repo = pname;

```suggestion
    repo = "html2text";
```
