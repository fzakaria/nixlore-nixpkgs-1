From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bespon: 0.6.0 -> 0.7.0
Date: Fri, 20 Oct 2023 12:03:00 +0000
Message-ID: <261822.rc1366881830@nixpkgs.nixlore.dev>
In-Reply-To: <261822.patch.e6c137461126@nixpkgs.nixlore.dev>
References: <261822@nixpkgs.nixlore.dev> <261822.patch.e6c137461126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261822#discussion_r1366881830
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bespon/default.nix b/pkgs/development/python-modules/bespon/default.nix
> @@ -1,18 +1,20 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "2f2bda67fea8ee95c8aa7e885835ab88bdbfa392a94077ce1c9d29017420ce7a";
> +    hash = "sha256-dGtXw4uq6pdyXBVfSi9s7kCFUqA1PO7qWEGY0JNAz8Q=";
>    };
>  
> -  propagatedBuildInputs = [ ];
> +  propagatedBuildInputs = [ python3Packages.setuptools ];

```suggestion
  nativeBuildInputs = [ setuptools ];
```
