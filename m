From: "danielrolls" <danielrolls@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] specup: init
Date: Sun, 04 Feb 2024 17:03:24 +0000
Message-ID: <286323.c1925836407@nixpkgs.nixlore.dev>
In-Reply-To: <286323@nixpkgs.nixlore.dev>
References: <286323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286323#issuecomment-1925836407
X-GitHub-Login: danielrolls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked closures by running the following commands. I'm just preempting a request from a similar PR.

```
$ nix path-info -Sh .#specup
/nix/store/npwb53371yb2ya0zvjx9igkbv0nnxx6x-specup-0.1.0.1-bin	  63.2M
```

```
$ nix path-info -r .#specup
evaluating derivation 'git+file:///home/dan/repos/nixpkgs#specup'/nix/store/bncqz1jnd3mkssg2rbx3qgqy55bi0m7g-xgcc-13.2.0-libgcc
/nix/store/mgkvalznvc8ik2r9p93445vjbd80ax00-libunistring-1.1
/nix/store/x3wc0s3165pfcakkbbc22j7k5hndc73k-libidn2-2.3.4
/nix/store/7jiqcrg061xi5clniy7z5pvkc4jiaqav-glibc-2.38-27
/nix/store/1l3a02nqq5b5v7rhchj89hi7plmbza5r-openssl-3.0.12
/nix/store/4znq11s8j9d29kj2l4qivl5pyhbbzy8q-zlib-1.3
/nix/store/4hdjb7r9k0dpcyk11k568c6y9kdgf6zc-libssh2-1.11.0
/nix/store/4z9wwg9lgdy30drvizy891zisj2makq4-nghttp2-1.57.0-lib
/nix/store/9nsd8bhgzb7ar3366lvlycj9lr0wldpx-brotli-1.1.0-lib
/nix/store/kbsb6s8djydiawgswnm8j5bwn1yxaqb7-gcc-13.2.0-libgcc
/nix/store/np3cndfk53miqg2cilv7vfdxckga665h-gcc-13.2.0-lib
/nix/store/b5r5rikbdpr6qs4wfm6dxz9dbrmyvps6-gmp-with-cxx-6.3.0
/nix/store/c5gp1vii3qmma428db3gyyb91p710whs-zstd-1.5.5
/nix/store/cjbyb45nxiqidj95c4k1mh65azn1x896-bash-5.2-p21
/nix/store/d3jhphmgval3c9hhvmz04qj3qavy8hns-keyutils-1.6.3-lib
/nix/store/dx65xxpnmcb4a3pjkqp74zibxd7wb16x-xz-5.4.5
/nix/store/jqcm3z315k4dx4qqdcvvs3b80fganpbr-libkrb5-1.21.2
/nix/store/l5rgcblia1bvrhp8p7s9xbyhf25alnpy-curl-8.5.0
/nix/store/npfpil5nswlaqy7y56dwp0csj91pjiyd-libffi-3.4.4
/nix/store/rmnl7cvvr3gfx4g821xbcaqy3x0g6v6r-bzip2-1.0.8
/nix/store/qnlgnpvh94xw2j3pm5f02iw102lx6llc-elfutils-0.190
/nix/store/npwb53371yb2ya0zvjx9igkbv0nnxx6x-specup-0.1.0.1-bin
```
