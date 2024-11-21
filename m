From: "klausweiss" <klausweiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: steam-fhsenv-rootfs
Date: Thu, 21 Nov 2024 20:00:53 +0000
Message-ID: <357426.c2492150606@nixpkgs.nixlore.dev>
In-Reply-To: <357426@nixpkgs.nixlore.dev>
References: <357426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357426#issuecomment-2492150606
X-GitHub-Login: klausweiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid that's everything:
```shell
> find /tmp/nix-build-steam-fhsenv-rootfs.drv-0/
/tmp/nix-build-steam-fhsenv-rootfs.drv-0/
/tmp/nix-build-steam-fhsenv-rootfs.drv-0/build
/tmp/nix-build-steam-fhsenv-rootfs.drv-0/build/env-vars
/tmp/nix-build-steam-fhsenv-rootfs.drv-0/build/.attrs.json
/tmp/nix-build-steam-fhsenv-rootfs.drv-0/build/.attrs.sh
```

For reference, I rebuilt with
```
sudo nixos-rebuild -j 14 test --flake /etc/nixos#default --impure --keep-failed
```
