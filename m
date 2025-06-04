From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lighthouse: mark cross as broken
Date: Wed, 04 Jun 2025 08:23:12 +0000
Message-ID: <413838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413838
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempted x86_64-linux → aarch64-linux
```
  = note: /nix/store/fpz5h4ar7bi32q1flhkjjkwbkl0zhb9a-binutils-2.44/bin/ld: skipping incompatible /nix/store/ni3k23n2h5w0rh22qr5m6pp3zk28dzrg-openssl-aarch64-unknown-linux-gnu-3.4.1/lib/libssl.so when searching for -lssl
          /nix/store/fpz5h4ar7bi32q1flhkjjkwbkl0zhb9a-binutils-2.44/bin/ld: cannot find -lssl: No such file or directory
          /nix/store/fpz5h4ar7bi32q1flhkjjkwbkl0zhb9a-binutils-2.44/bin/ld: skipping incompatible /nix/store/ni3k23n2h5w0rh22qr5m6pp3zk28dzrg-openssl-aarch64-unknown-linux-gnu-3.4.1/lib/libssl.so when searching for -lssl
          /nix/store/fpz5h4ar7bi32q1flhkjjkwbkl0zhb9a-binutils-2.44/bin/ld: skipping incompatible /nix/store/ni3k23n2h5w0rh22qr5m6pp3zk28dzrg-openssl-aarch64-unknown-linux-gnu-3.4.1/lib/libcrypto.so when searching for -lcrypto
          /nix/store/fpz5h4ar7bi32q1flhkjjkwbkl0zhb9a-binutils-2.44/bin/ld: cannot find -lcrypto: No such file or directory
          /nix/store/fpz5h4ar7bi32q1flhkjjkwbkl0zhb9a-binutils-2.44/bin/ld: skipping incompatible /nix/store/ni3k23n2h5w0rh22qr5m6pp3zk28dzrg-openssl-aarch64-unknown-linux-gnu-3.4.1/lib/libcrypto.so when searching for -lcrypto
          collect2: error: ld returned 1 exit status
error: could not compile `deposit_contract` (build script) due to 1 previous error
```

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/413838
base-commit: 1202389e9d4a676cbef0060454b14be20b14a64a
