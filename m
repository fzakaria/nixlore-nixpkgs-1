From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.kernels.linux_lqx
Date: Mon, 13 May 2024 13:28:24 +0000
Message-ID: <311365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311365
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Switch kernel to LQX (`boot.kernelPackages = pkgs.linuxPackages_lqx;`)

### Build log

https://gist.github.com/GGG-KILLER/e27fd7b8726e164933801eeca798c341

Important lines:
```
error: option not set correctly: ZSWAP_COMPRESSOR_DEFAULT (wanted 'lz4', got 'zstd')
error: option not set correctly: ZSWAP_COMPRESSOR_DEFAULT_LZ4 (wanted 'y', got 'n')
```

### Additional context

None.

### Notify maintainers
@JerrySM64 


### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Revision of nixpkgs: 6143fc5eeb9c4f00163267708e26191d1e918932

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.6-lqx2, NixOS, 24.05 (Uakari), 24.05.20240502.63c3a29`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.2`
 - nixpkgs: `/nix/store/p69bcs7ma6ijj8v9xsrg3nq3nn8ryn95-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311365
