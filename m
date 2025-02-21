From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No `pkgsCross.x86_64-multiplatform`
Date: Fri, 21 Feb 2025 20:00:27 +0000
Message-ID: <384030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384030
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There appears to be no `pkgsCross` for a generic `x86_64` Linux?

```
nix-repl> pkgs.pkgsCross.aarch64-multiplatform.lix
«derivation /nix/store/8jx8j1kqp5z8497183rzirw4ijnwff0j-lix-aarch64-unknown-linux-gnu-2.91.1.drv»

nix-repl> pkgs.pkgsCross.x86_64-
pkgs.pkgsCross.x86_64-darwin         pkgs.pkgsCross.x86_64-netbsd         pkgs.pkgsCross.x86_64-unknown-redox
pkgs.pkgsCross.x86_64-embedded       pkgs.pkgsCross.x86_64-netbsd-llvm
pkgs.pkgsCross.x86_64-freebsd        pkgs.pkgsCross.x86_64-openbsd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/384030
