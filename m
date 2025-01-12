From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zxpy: 1.6.3 -> 1.6.4
Date: Sun, 12 Jan 2025 04:36:29 +0000
Message-ID: <373098.rc1912365743@nixpkgs.nixlore.dev>
In-Reply-To: <373098.patch.d682baadd396@nixpkgs.nixlore.dev>
References: <373098@nixpkgs.nixlore.dev> <373098.patch.d682baadd396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373098#discussion_r1912365743
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zx/zxpy/package.nix b/pkgs/by-name/zx/zxpy/package.nix
> @@ -2,32 +2,23 @@
> [...]
> -      url = "https://github.com/tusharsadhwani/zxpy/commit/95ad80caddbab82346f60ad80a601258fd1238c9.patch";
> -      hash = "sha256-iXasOKjWuxNjjTpb0umNMNhbFgBjsu5LsOpTaXllATM=";
> -    })
> -  ];
> -
>    nativeBuildInputs = [
>      python3.pkgs.setuptools
>      python3.pkgs.wheel

```suggestion
  build-system = [
    python3.pkgs.setuptools
```
