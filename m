From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.aiounittest: 1.4.2 -> 1.4.3
Date: Tue, 11 Feb 2025 20:08:28 +0000
Message-ID: <381025.rc1951524980@nixpkgs.nixlore.dev>
In-Reply-To: <381025.patch.b1c823e56b3d@nixpkgs.nixlore.dev>
References: <381025@nixpkgs.nixlore.dev> <381025.patch.b1c823e56b3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381025#discussion_r1951524980
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiounittest/default.nix b/pkgs/development/python-modules/aiounittest/default.nix
> @@ -9,14 +9,14 @@
> [...]
>      owner = "kwarunek";
>      repo = pname;
>      tag = version;
> -    hash = "sha256-7lDOI1SHPpRZLTHRTmfbKlZH18T73poJdFyVmb+HKms=";
> +    hash = "sha256-hcfcB2SMduTopqdRdMi63UTTD7BWc5g2opAfahWXjlw=";
>    };
>  
>    nativeBuildInputs = [ setuptools ];

```suggestion
  build-system = [ setuptools ];
```
and use `dependencies`
