From: "easrng" <easrng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma-vault doesn't function properly without cryfs installed
Date: Sat, 09 Dec 2023 00:21:26 +0000
Message-ID: <273046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273046
X-GitHub-Login: easrng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
plasma-vault doesn't function properly for cryfs vaults without having cryfs globally installed

### Steps To Reproduce
Steps to reproduce the behavior:
1. install plasma-vault
2. create a cryfs vault
3. observe empty cipher list

### Expected behavior
plasma-vault should be able to run `cryfs --show-ciphers`.

### Additional context
it looks like there are still some places where the plasma-vault source needs to be patched to point at the proper binaries

### Notify maintainers

@ttuegel @nyanloutre

### Metadata

```console
[me@thonkpad-nix:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.64, NixOS, 23.11 (Tapir), 23.11.928.50aa30a13c4a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273046
