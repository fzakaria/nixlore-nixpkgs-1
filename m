From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.aiosomecomfort: 0.0.25 -> 0.0.26
Date: Wed, 27 Nov 2024 06:00:10 +0000
Message-ID: <359499.rc1859986613@nixpkgs.nixlore.dev>
In-Reply-To: <359499.patch.270dc7bf9287@nixpkgs.nixlore.dev>
References: <359499@nixpkgs.nixlore.dev> <359499.patch.270dc7bf9287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359499#discussion_r1859986613
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiosomecomfort/default.nix b/pkgs/development/python-modules/aiosomecomfort/default.nix
> @@ -19,7 +19,7 @@ buildPythonPackage rec {
>      owner = "mkmer";
>      repo = "AIOSomecomfort";
>      rev = "refs/tags/${version}";
> -    hash = "sha256-EmglZW9gzgswxoEtDT+evjn8N+3aPooYFudwAXP8XEE=";
> +    hash = "sha256-Vu49mJoS2FTXvlyJ/BFDJmh8uS/ZYM+Lb3IO8TTcZYg=";
>    };
>  
>    nativeBuildInputs = [ setuptools ];

```suggestion
  build-system = [ setuptools ];
```
