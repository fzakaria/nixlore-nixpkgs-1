From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] home-assistant: 2024.7.4 -> 2024.8.0
Date: Fri, 09 Aug 2024 12:14:11 +0000
Message-ID: <333095.c2277810825@nixpkgs.nixlore.dev>
In-Reply-To: <333095@nixpkgs.nixlore.dev>
References: <333095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333095#issuecomment-2277810825
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A python3.pkgs.boto3
these 2 derivations will be built:
  /nix/store/1gl1gzch1rd89qr17ns83493gv7vx09l-source.drv
  /nix/store/fp7f6b4r4qrcvg3rarwj1hpb56kw1ilx-python3.12-boto3-1.34.131.drv
building '/nix/store/1gl1gzch1rd89qr17ns83493gv7vx09l-source.drv'...

trying https://github.com/boto/boto3/archive/refs/tags/1.34.131.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  803k    0  803k    0     0  1117k      0 --:--:-- --:--:-- --:--:-- 1117k
unpacking source archive /build/1.34.131.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/1gl1gzch1rd89qr17ns83493gv7vx09l-source.drv':
         specified: sha256-ZipBiB09Bg1D5Ly6R5DkValGe1tDq55b7LnrqU71y/A=
            got:    sha256-fiUguOzNF9T3CcGD1mYl2b5QFbvBG8wNOd3Or2NR66E=
error: 1 dependencies of derivation '/nix/store/fp7f6b4r4qrcvg3rarwj1hpb56kw1ilx-python3.12-boto3-1.34.131.drv' failed to build
```
