From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vllm: use python 3.12 temporarily
Date: Sat, 21 Jun 2025 12:54:25 +0000
Message-ID: <418533.rc2160030700@nixpkgs.nixlore.dev>
In-Reply-To: <418533.patch.dc86320b389b@nixpkgs.nixlore.dev>
References: <418533@nixpkgs.nixlore.dev> <418533.patch.dc86320b389b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418533#discussion_r2160030700
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9724,7 +9724,9 @@ with pkgs;
>      hdf5 = hdf5.override { usev110Api = true; };
>    };
>  
> -  vllm = with python3Packages; toPythonApplication vllm;
> +  # Temporarily use pytyhon 3.12

```suggestion
  # Temporarily use python 3.12
```
