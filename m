From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.python-otbr-api: 2.6.0 -> 2.7.0
Date: Fri, 17 Jan 2025 14:47:09 +0000
Message-ID: <374464.rc1920301239@nixpkgs.nixlore.dev>
In-Reply-To: <374464.patch.51b5a56827d9@nixpkgs.nixlore.dev>
References: <374464@nixpkgs.nixlore.dev> <374464.patch.51b5a56827d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374464#discussion_r1920301239
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-otbr-api/default.nix b/pkgs/development/python-modules/python-otbr-api/default.nix
> @@ -23,12 +23,12 @@ buildPythonPackage rec {
> [...]
>      repo = "python-otbr-api";
>      tag = version;
> -    hash = "sha256-RMj4NdEbMIxh2PDzbhUWgmcdzRXY8RxcQNN/bbGOW5Q=";
> +    hash = "sha256-irQ4QvpGIAYYKq0UqLuo7Nrnde905+GJFd4HkxsCDmQ=";
>    };
>  
> -  nativeBuildInputs = [ setuptools ];
> +  build-setup = [ setuptools ];

```suggestion
  build-system = [ setuptools ];
```
