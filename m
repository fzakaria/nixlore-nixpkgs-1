From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages: update font related packages (fonttools, ufoprocessor, afdko, fontpens)
Date: Mon, 09 Dec 2024 17:32:14 +0000
Message-ID: <363578.rc1876398052@nixpkgs.nixlore.dev>
In-Reply-To: <363578.patch.564919392a08@nixpkgs.nixlore.dev>
References: <363578@nixpkgs.nixlore.dev> <363578.patch.564919392a08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363578#discussion_r1876398052
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ufoprocessor/default.nix b/pkgs/development/python-modules/ufoprocessor/default.nix
> @@ -14,32 +14,32 @@
> [...]
> -    inherit version;
> -    sha256 = "0ns11aamgavgsfj8qf5kq7dvzmgl0mhr1cbych2f075ipfdvva5s";
> -    extension = "zip";
> +    inherit pname version;
> +    sha256 = "1187g7xs6z8i2hzfkqhfd59qsdvzydqnmwhaz71nsi1zf5bw59gw";
>    };
>  
>    nativeBuildInputs = [ setuptools-scm ];

```suggestion
  build-system = [ setuptools-scm ];
```
