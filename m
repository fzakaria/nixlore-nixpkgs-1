From: "terxw" <terxw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grub2.12 Hash mismatch in fixed output derivation '/nix/store/bymdgh24nqpbi25rqnl30krcmj2kkxfb-23_CVE-2024-49504.patch.drv
Date: Wed, 04 Jun 2025 16:25:13 +0000
Message-ID: <413965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413965
X-GitHub-Login: terxw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After updating my flake.lock I cannot rebuilt my configuration. Repeatedly I got hash mismatch 

Nixpkgs version

25.11 unstable

In the mean time I am trying to garbage collect and repairing nix store, without change.



### Steps to reproduce

```nixos-rebuild --sudo switch -L -v -j 8 --flake .#$(hostname) --impure --show-trace```

### Expected behaviour

Succesfull nixos-rebuild and activation

### Screenshots

_No response_

### Relevant log output

```console
.patch>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
31_net_tftp_fix_stack_buffer_overflow_in_tftp_open.patch>                                  Dload  Upload   Total   Spent    Left  Speed
32-bit.patch>
32-bit.patch> trying https://web.git.kernel.org/pub/scm/fs/xfs/xfsprogs-dev.git/patch/mkfs/proto.c?id=a5466cee9874412cfdd187f07c5276e1d4ef0fea
32-bit.patch>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
32-bit.patch>                                  Dload  Upload   Total   Spent    Left  Speed
building '/nix/store/1f7lcg9ixvk2b9f4yy5nwjvfg57x1aam-33_kern_dl_fix_for_an_integer_overflow_in_grub_dl_ref.patch.drv'...
23_CVE> 100   154  100   154    0     0    326      0 --:--:-- --:--:-- --:--:--   326
23_CVE> 100 10716    0 10716    0     0  11039      0 --:--:-- --:--:-- --:--:-- 11039
23_prerequisite_1_key_protector_add_key_protectors_framework.patch> 100   154  100   154    0     0    336      0 --:--:-- --:--:-- --:--:--   336
23_prerequisite_1_key_protector_add_key_protectors_framework.patch> 100  6954    0  6954    0     0   3609      0 --:--:--  0:00:01 --:--:-- 57471
2e6b24bf1f946c30d789b114dfd56e91b99039fe.patch?full_index=1> 100  3601  100  3601    0     0   9603      0 --:--:-- --:--:-- --:--:--  9602
30_CVE> 100   154  100   154    0     0    333      0 --:--:-- --:--:-- --:--:--   333
30_CVE> 100  2905    0  2905    0     0   3126      0 --:--:-- --:--:-- --:--:--  3126
31_net_tftp_fix_stack_buffer_overflow_in_tftp_open.patch> 100   154  100   154    0     0    336      0 --:--:-- --:--:-- --:--:--   336
31_net_tftp_fix_stack_buffer_overflow_in_tftp_open.patch> 100  3556    0  3556    0     0   1855      0 --:--:--  0:00:01 --:--:-- 32623
32-bit.patch> 100  1415  100  1415    0     0  19115      0 --:--:-- --:--:-- --:--:-- 19383
32_CVE>
32_CVE> trying https://git.savannah.gnu.org/cgit/grub.git/patch/?id=2c34af908ebf4856051ed29e46d88abd2b20387f
32_CVE>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
32_CVE>                                  Dload  Upload   Total   Spent    Left  Speed
32_CVE> 100   154  100   154    0     0    336      0 --:--:-- --:--:-- --:--:--   336
32_CVE> 100  1197    0  1197    0     0    422      0 --:--:--  0:00:02 --:--:--  1159
error: hash mismatch in fixed-output derivation '/nix/store/bymdgh24nqpbi25rqnl30krcmj2kkxfb-23_CVE-2024-49504.patch.drv':
         specified: sha256-U7lNUb4iVAyQ1yEg5ECHCQGE51tKvY13T9Ji09Q1W9Y=
            got:    sha256-GejDL9IKbmbSUmp8F1NuvBcFAp2/W04jxmOatI5dKn8=
error: 1 dependencies of derivation '/nix/store/cp8x6a5wjkal7frjq0n25iiw4c64dlrr-grub-2.12.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mvn32ajnay38xk8k1b0ilhss6p1hlrx4-grub-2.12.drv' failed to build
building '/nix/store/hp2jq6h1b3pnxajjz4cv8432vbq1ail2-33f6e1ea296cd20366ab94e666b03899a081af94.patch?full_index=1.drv'...
building '/nix/store/ym8g5zav87iaymjx90r53bsg2n3mylgv-3b78bea15245e2bd2417c25ba5c2b8b15b07793c.patch.drv'...
building '/nix/store/yxc9pw04bbcybj9ja9xch4cpla6m5shg-3c3a1cf915e62b730db854d8007ba835cb38677c.patch.drv'...
building '/nix/store/ddqs75745d0skkzipvvkp2xyslpqpv6s-3e4546d5bd38a1e98d4bd2de48631abf0398a3a2.diff.drv'...
building '/nix/store/pqk2fhdifp2rq3528xcg91b8rhx666zw-499bc0153a99f8c8fd00143dd81fc0d858a5b509.patch?full_index=1.drv'...
building '/nix/store/2lv0v92hw24g0996r0l47z68hc68r0d5-4bd9a71f3539b5ce47f0c67ab5e01f3196dc8ef9.patch?full_index=1.drv'...
building '/nix/store/qgndy3l7qp1gjl4b31j5jccqk47b14yk-56807922f847ddac231a53d5b03eef70092b987c.patch.drv'...
building '/nix/store/caw4h5idas8kc48fqvaasyxg4g7lvpz5-631e5be0d7a7e4c7086b9778bc8fac809f96d336.patch.drv'...
error: 1 dependencies of derivation '/nix/store/m59lf248s1lcqzydq9rax3gqgyvdrifg-grub-config.xml.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w1fcgyjcv2imrg3j1crmrjk54hbifads-install-grub.sh.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kjci4cl09sil4vi8dgyg1lv4ldfmhaid-nixos-system-timelinex--.drv' failed to build
```

### Additional context

As next step I am trying nixos-rebuil build on another machine, will see...

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.14.7, NixOS, 25.11 (Xantusia), 25.11.20250520.2795c50`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/p893dkrzm5rxvhnqh092prgi1a7dzmcy-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/413965
