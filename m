From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Issue: Unable to install Davinci Resolve
Date: Sat, 20 Jan 2024 00:42:51 +0000
Message-ID: <282182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282182
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to install Davinci Resolve, I am using the latest NixOS (23.11)

```
...
url: (3) URL rejected: Malformed input to a URL function
error: builder for '/nix/store/hqk5g985fk4m4nscavx251dw0wphmlww-davinci-resolve-src.zip.drv' failed with exit code 3
error: 1 dependencies of derivation '/nix/store/xqxgkcj11fx849bpm1q866i8g4hbz548-davinci-resolve-18.6.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c9pmqssyn21vjj084yyhsrqlxbw2xlxz-davinci-resolve-18.6.3-usr-target.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1gs6rv2k1vjkrypiwgw85kzva0zvx81h-davinci-wrapper.drv' failed to build
error: 1 dependencies of derivation '/nix/store/37r0vy80n5zph1i4i0fpd1xhkyr9d744-davinci-resolve-18.6.3-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5x1q89z013cn5in73npa31kl4ghbkzh7-davinci-resolve-18.6.3-bwrap.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qaaigmmnmlnyjh7hrgq9ipjwsa00hr9a-davinci-resolve-18.6.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lyhi1df972ciph644ickcl51b3hvqj78-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r4a527xyr26s60fpbvjyj0f07djgm6rb-nixos-system-nixos-23.11.3326.d2003f2223cb.drv' failed to build
...
```

```
...
error: builder for '/nix/store/hqk5g985fk4m4nscavx251dw0wphmlww-davinci-resolve-src.zip.drv' failed with exit code 3;
       last 2 log lines:
       > downloadid is 5e61e3f70f7f4d11870586669cdf4d0f
       > curl: (3) URL rejected: Malformed input to a URL function
       For full logs, run 'nix-store -l /nix/store/hqk5g985fk4m4nscavx251dw0wphmlww-davinci-resolve-src.zip.drv'.
error: 1 dependencies of derivation '/nix/store/xqxgkcj11fx849bpm1q866i8g4hbz548-davinci-resolve-18.6.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c9pmqssyn21vjj084yyhsrqlxbw2xlxz-davinci-resolve-18.6.3-usr-target.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1gs6rv2k1vjkrypiwgw85kzva0zvx81h-davinci-wrapper.drv' failed to build
error: 1 dependencies of derivation '/nix/store/37r0vy80n5zph1i4i0fpd1xhkyr9d744-davinci-resolve-18.6.3-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5x1q89z013cn5in73npa31kl4ghbkzh7-davinci-resolve-18.6.3-bwrap.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qaaigmmnmlnyjh7hrgq9ipjwsa00hr9a-davinci-resolve-18.6.3.drv' failed to build
...
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282182
