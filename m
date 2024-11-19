From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cplay-ng: 5.2.0 -> 5.3.1
Date: Tue, 19 Nov 2024 14:06:23 +0000
Message-ID: <357093.rc1848429396@nixpkgs.nixlore.dev>
In-Reply-To: <357093.patch.fd17f3cd76eb@nixpkgs.nixlore.dev>
References: <357093@nixpkgs.nixlore.dev> <357093.patch.fd17f3cd76eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357093#discussion_r1848429396
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cplay-ng/package.nix b/pkgs/by-name/cp/cplay-ng/package.nix
> @@ -8,19 +8,22 @@
> [...]
>    };
>  
>    nativeBuildInputs = [
>      makeWrapper
> +    python3.pkgs.setuptools
>    ];
>  
> +  format = "pyproject";

```suggestion
  pyproject = true;
  
  build-system = [ setuptools ];
```
