From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Knot-dns backup gives error: (unknown system error)
Date: Wed, 10 Jul 2024 02:29:28 +0000
Message-ID: <325996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325996
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Backup does not work correctly

### Steps To Reproduce
```
$ knotc zone-backup +backupdir /var/spool/backup
error:  (unknown system error)
```

### Expected behavior
Expected is to create a backup.

### Additional context
There is nothing more in logs, even with `debug` level enabled.

### Notify maintainers

@vcunat 

### Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-31-generic, NixOS, 24.11 (Vicuna), 24.11pre650378.655a58a72a66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325996
