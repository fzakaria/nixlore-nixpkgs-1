From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: prefix libPath with lib in manifest builder
Date: Wed, 13 Dec 2023 01:09:32 +0000
Message-ID: <273779.c1853106904@nixpkgs.nixlore.dev>
In-Reply-To: <273779@nixpkgs.nixlore.dev>
References: <273779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273779#issuecomment-1853106904
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess we're good
>
> ```shell
> ❯ nix build -I nixpkgs=flake:github:ConnorBaker/nixpkgs/fix/cudaPackages-libPath-manifest-builder -f '<nixpkgs>' --arg config '{ allowUnfree = true; }' cudaPackages.cutensor
> ❯ ls result/lib
> libcutensorMg.so  libcutensorMg.so.1  libcutensorMg.so.1.7.0  libcutensorMg_static.a  libcutensor.so  libcutensor.so.1  libcutensor.so.1.7.0  libcutensor_static.a
> ```
>
> Btw I only now noticed that `pname = "libcutensor"` but the attribute is `"cutensor"`. Has it always been this way? 🤔

Indeed it has :l
