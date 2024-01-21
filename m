From: "colons" <colons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ir.lv2 does not build because it is no longer hosted on github
Date: Sun, 21 Jan 2024 21:04:00 +0000
Message-ID: <282694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282694
X-GitHub-Login: colons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
ir.lv2 [has moved](https://github.com/tomscii/ir.lv2/commit/9a755e49330ab36384ffe991b31abb8f10f9ecc8), including release tarballs. the derivation should be updated to point at tags in the [new repo](https://git.hq.sig7.se/ir.lv2.git)

### Steps To Reproduce
Steps to reproduce the behavior:
1. try to build ir.lv2

### Expected behavior
a successful build

### Actual behavior
a 404 when attempting to download the release tarball

### Notify maintainers

@magnetophon 

### Metadata

i don't think this matters here, but for completeness:

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.72, NixOS, 23.11 (Tapir), 23.11.2962.b8dd8be3c790`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, musnix, nixos-23.11, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282694
