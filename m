From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxPackages_5_{10,15}_hardened.ajantv2
Date: Wed, 18 Jun 2025 19:46:58 +0000
Message-ID: <417937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417937
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Hydra

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/285940098 https://hydra.nixos.org/build/285929027

### Relevant log output
```console
/nix/store/pwgzd9xh1hjw81l7n2y7n09sab6x0nxl-linux-hardened-5.15.175-dev/lib/modules/5.15.175-hardened1/source/include/linux/stddef.h:8:14: error: positional initialization of field in 'struct' declared with 'designated_init' attribute [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdesignated-init-Werror=designated-init8;;]
    8 | #define NULL ((void *)0)
      |              ^
/build/source/driver/linux/ntv2dma.c:32:44: note: in expansion of macro 'NULL'
   32 | static struct ntv2_page_fops rdma_fops = { NULL, NULL, NULL, NULL};
      |                                            ^~~~
/nix/store/pwgzd9xh1hjw81l7n2y7n09sab6x0nxl-linux-hardened-5.15.175-dev/lib/modules/5.15.175-hardened1/source/include/linux/stddef.h:8:14: note: (near initialization for 'rdma_fops')
    8 | #define NULL ((void *)0)
      |              ^
/build/source/driver/linux/ntv2dma.c:32:44: note: in expansion of macro 'NULL'
   32 | static struct ntv2_page_fops rdma_fops = { NULL, NULL, NULL, NULL};
      |                                            ^~~~
/nix/store/pwgzd9xh1hjw81l7n2y7n09sab6x0nxl-linux-hardened-5.15.175-dev/lib/modules/5.15.175-hardened1/source/include/linux/stddef.h:8:14: error: invalid initializer
    8 | #define NULL ((void *)0)
      |              ^
/build/source/driver/linux/ntv2dma.c:32:44: note: in expansion of macro 'NULL'
   32 | static struct ntv2_page_fops rdma_fops = { NULL, NULL, NULL, NULL};
      |                                            ^~~~
/nix/store/pwgzd9xh1hjw81l7n2y7n09sab6x0nxl-linux-hardened-5.15.175-dev/lib/modules/5.15.175-hardened1/source/include/linux/stddef.h:8:14: note: (near initialization for 'rdma_fops.<anonymous>')
    8 | #define NULL ((void *)0)
      |              ^
/build/source/driver/linux/ntv2dma.c:32:44: note: in expansion of macro 'NULL'
   32 | static struct ntv2_page_fops rdma_fops = { NULL, NULL, NULL, NULL};
      |                                            ^~~~
/nix/store/pwgzd9xh1hjw81l7n2y7n09sab6x0nxl-linux-hardened-5.15.175-dev/lib/modules/5.15.175-hardened1/source/include/linux/stddef.h:8:14: error: positional initialization of field in 'struct' declared with 'designated_init' attribute [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdesignated-init-Werror=designated-init8;;]
    8 | #define NULL ((void *)0)
      |              ^
/build/source/driver/linux/ntv2dma.c:32:50: note: in expansion of macro 'NULL'
   32 | static struct ntv2_page_fops rdma_fops = { NULL, NULL, NULL, NULL};
      |                                                  ^~~~
/nix/store/pwgzd9xh1hjw81l7n2y7n09sab6x0nxl-linux-hardened-5.15.175-dev/lib/modules/5.15.175-hardened1/source/include/linux/stddef.h:8:14: note: (near initialization for 'rdma_fops')
    8 | #define NULL ((void *)0)
      |              ^
/build/source/driver/linux/ntv2dma.c:32:50: note: in expansion of macro 'NULL'
   32 | static struct ntv2_page_fops rdma_fops = { NULL, NULL, NULL, NULL};
      |                                                  ^~~~
/nix/store/pwgzd9xh1hjw81l7n2y7n09sab6x0nxl-linux-hardened-5.15.175-dev/lib/modules/5.15.175-hardened1/source/include/linux/stddef.h:8:14: error: positional initialization of field in 'struct' declared with 'designated_init' attribute [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdesignated-init-Werror=designated-init8;;]
    8 | #define NULL ((void *)0)
      |              ^
/build/source/driver/linux/ntv2dma.c:32:56: note: in expansion of macro 'NULL'
   32 | static struct ntv2_page_fops rdma_fops = { NULL, NULL, NULL, NULL};
      |                                                        ^~~~
/nix/store/pwgzd9xh1hjw81l7n2y7n09sab6x0nxl-linux-hardened-5.15.175-dev/lib/modules/5.15.175-hardened1/source/include/linux/stddef.h:8:14: note: (near initialization for 'rdma_fops')
    8 | #define NULL ((void *)0)
      |              ^
/build/source/driver/linux/ntv2dma.c:32:56: note: in expansion of macro 'NULL'
   32 | static struct ntv2_page_fops rdma_fops = { NULL, NULL, NULL, NULL};
      |                                                        ^~~~
/nix/store/pwgzd9xh1hjw81l7n2y7n09sab6x0nxl-linux-hardened-5.15.175-dev/lib/modules/5.15.175-hardened1/source/include/linux/stddef.h:8:14: error: positional initialization of field in 'struct' declared with 'designated_init' attribute [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdesignated-init-Werror=designated-init8;;]
    8 | #define NULL ((void *)0)
      |              ^
/build/source/driver/linux/ntv2dma.c:32:62: note: in expansion of macro 'NULL'
   32 | static struct ntv2_page_fops rdma_fops = { NULL, NULL, NULL, NULL};
      |                                                              ^~~~
/nix/store/pwgzd9xh1hjw81l7n2y7n09sab6x0nxl-linux-hardened-5.15.175-dev/lib/modules/5.15.175-hardened1/source/include/linux/stddef.h:8:14: note: (near initialization for 'rdma_fops')
    8 | #define NULL ((void *)0)
      |              ^
/build/source/driver/linux/ntv2dma.c:32:62: note: in expansion of macro 'NULL'
   32 | static struct ntv2_page_fops rdma_fops = { NULL, NULL, NULL, NULL};
      |                                                              ^~~~
```
### Additional context

Tracking: #388196

### System metadata

Hydra

### Notify maintainers

@lukegb

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/417937
