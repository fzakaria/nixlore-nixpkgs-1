From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.speechrecognition: add optional dependencies and devendor dependencies
Date: Fri, 16 Aug 2024 19:55:55 +0000
Message-ID: <334707.rc1720292080@nixpkgs.nixlore.dev>
In-Reply-To: <334707.patch.07544dd438da@nixpkgs.nixlore.dev>
References: <334707@nixpkgs.nixlore.dev> <334707.patch.07544dd438da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334707#discussion_r1720292080
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/speechrecognition/default.nix b/pkgs/development/python-modules/speechrecognition/default.nix
> @@ -26,29 +32,47 @@ buildPythonPackage rec {
>      hash = "sha256-icXZUg2lVLo8Z5t9ptDj67BjQLnEgrG8geYZ/lZeJt4=";
>    };
>  
> +  postPatch = ''
> +    # Remove Bundled binarys

```suggestion
    # Remove Bundled binaries
```
