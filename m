From: "meirisoda" <meirisoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kime
Date: Sun, 10 Nov 2024 21:17:59 +0000
Message-ID: <355070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355070
X-GitHub-Login: meirisoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *kime* on unstable

### Build log

```
note: /nix/store/pbixrqd120nnw8a0ygfpm3mnwlr1mbj7-binutils-2.43.1/bin/ld: cannot find -lkime_engine: No such file or directory
       >           collect2: error: ld returned 1 exit status
       >           
       >
       > error: could not compile `kime-xim` (bin "kime-xim") due to 1 previous error
       > error: linking with `/nix/store/hgw57m0jh2w10jsv8x86ng267pm5sla8-gcc-wrapper-13.3.0/bin/cc` failed: exit status: 1
```


### Notify maintainers
@Riey 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355070
