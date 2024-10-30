From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lightworks-2023.2: `version `OPENSSL_3.3.0' not found`
Date: Wed, 30 Oct 2024 02:20:22 +0000
Message-ID: <352255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352255
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Launching lightworks causes the following:
```
lightworks-2023.2
/nix/store/cci5cs2sxi7vgl8prx3lmij5aablp363-lightworks-2023.2/lib/lightworks/ntcardvt: /nix/store/cci5cs2sxi7vgl8prx3lmij5aablp363-lightworks-2023.2/lib/lightworks/libcrypto.so.3: version `OPENSSL_3.3.0' not found (required by /nix/store/k09x35dsjavyy4xbfda7aafi1knwqd20-openssl-3.3.2/lib/libssl.so.3)
```
```
ldd /nix/store/k09x35dsjavyy4xbfda7aafi1knwqd20-openssl-3.3.2/lib/libssl.so.3
        linux-vdso.so.1 (0x000070bbc4640000)
        /nix/store/3cvjnss5xxhra4c8a87arr7f32xqi7fw-mesa-ec95f0-drivers/lib/libglapi.so.0 (0x000070bbc44f8000)
        libcrypto.so.3 => /nix/store/k09x35dsjavyy4xbfda7aafi1knwqd20-openssl-3.3.2/lib/libcrypto.so.3 (0x000070bbc3e00000)
        libdl.so.2 => /nix/store/sl141d1g77wvhr050ah87lcyz2czdxa3-glibc-2.40-36/lib/libdl.so.2 (0x000070bbc44f3000)
        libpthread.so.0 => /nix/store/sl141d1g77wvhr050ah87lcyz2czdxa3-glibc-2.40-36/lib/libpthread.so.0 (0x000070bbc44ee000)
        libc.so.6 => /nix/store/sl141d1g77wvhr050ah87lcyz2czdxa3-glibc-2.40-36/lib/libc.so.6 (0x000070bbc3c07000)
        /nix/store/sl141d1g77wvhr050ah87lcyz2czdxa3-glibc-2.40-36/lib64/ld-linux-x86-64.so.2 (0x000070bbc4642000)
```
### Additional context

Possibly related: https://github.com/NixOS/nixpkgs/pull/345039

### Notify maintainers

@antonxy
@vojta001
@kashw2

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.4-cachyos, NixOS, 24.11 (Vicuna), 24.11.20241025.18536bf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/wb6agba4kfsxpbnb5hzlq58vkjzvbsk6-source`
```
Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352255
