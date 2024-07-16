From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NWJS OSX ARM cpu support
Date: Tue, 16 Jul 2024 21:32:43 +0000
Message-ID: <327195.c2231862503@nixpkgs.nixlore.dev>
In-Reply-To: <327195@nixpkgs.nixlore.dev>
References: <327195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327195#issuecomment-2231862503
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 327195` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- nwjs
- nwjs-sdk
- onlykey

Output from running nwjs:
```
[0716/233131.556775:ERROR:zip.cc(179)] Cannot open '/nix/store/rc01ys009m960kcp7vkp99a4hy8c93jy-nwjs-0.89.0/nwjs-v0.89.0-osx-arm64/nwjs.app/Contents/Resources/app.nw': FILE_ERROR_NOT_FOUND: No such file or directory (2)
[74745:259:0716/233131.773830:ERROR:unexportable_key_mac.mm(348)] Unexportable keys unavailable because keychain-access-group entitlement missing or incorrect. Expected value: .io.nwjs.nwjs.devicetrust
[74745:41475:0716/233134.109507:ERROR:unexportable_key_mac.mm(348)] Unexportable keys unavailable because keychain-access-group entitlement missing or incorrect. Expected value: .io.nwjs.nwjs.unexportable-keys
```
