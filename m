From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtensorflow: 2.13.0 -> 2.14.0
Date: Sun, 10 Nov 2024 19:53:38 +0000
Message-ID: <272838.c2466876162@nixpkgs.nixlore.dev>
In-Reply-To: <272838@nixpkgs.nixlore.dev>
References: <272838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272838#issuecomment-2466876162
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> aarch64-linux hash
> 
> ```
> $ nix-build --system aarch64-linux -A python312Packages.tensorflowWithCuda
> ...
> error: hash mismatch in fixed-output derivation '/nix/store/dkh4r650lvmkwgc1vgbnn61gdwpiif0k-tensorflow-gpu-2.14.0-deps.tar.gz.drv':
>                 specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
>                    got:    sha256-9Al7JH93Q7D0xN5sjtk5VvZH+ge13nnMJOC8Py5f96g=
> ```

Thanks, added.
