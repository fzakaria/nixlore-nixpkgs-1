From: "pacjo" <pacjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nushell: NIX_LD and NIX_LD_LIBRARY_PATH not accessible by default
Date: Wed, 20 Mar 2024 12:46:22 +0000
Message-ID: <297449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297449
X-GitHub-Login: pacjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

With [nix-ld](https://github.com/Mic92/nix-ld/) configured and working in bash, it's broken in nushell. Developer mentioned [a solution](https://github.com/Mic92/nix-ld/issues/59), but it doesn't work out of the box. Can fix be added to the nushell package?

### Steps To Reproduce
Steps to reproduce the behavior:
1. configure [nix-ld](https://github.com/Mic92/nix-ld/)
2. run any binary from nushell
3. see error

### Expected behavior

Binary would execute just fine.

### Additional context

Fix: https://github.com/Mic92/nix-ld/issues/59

### Notify maintainers

@Br1ght0ne @JohnTitor @marsam @JoaquinTrinanes 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
~ ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.82, NixOS, 23.11 (Tapir), 23.11.5408.8ac30a39abc5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297449
