From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manga-ocr: 0.1.12 -> 0.1.13
Date: Sun, 20 Oct 2024 16:51:01 +0000
Message-ID: <350050.rc1807890426@nixpkgs.nixlore.dev>
In-Reply-To: <350050.patch.10e12eef3bc4@nixpkgs.nixlore.dev>
References: <350050@nixpkgs.nixlore.dev> <350050.patch.10e12eef3bc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350050#discussion_r1807890426
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manga-ocr/package.nix b/pkgs/by-name/ma/manga-ocr/package.nix
> @@ -8,15 +8,15 @@ with python3Packages;
>  
>  buildPythonPackage rec {
>    pname = "manga-ocr";
> -  version = "0.1.12";
> +  version = "0.1.13";
>    disabled = pythonOlder "3.7";
>    format = "pyproject";

format is deprecated. please change it as suggested
```suggestion
  pyproject = true;
```
