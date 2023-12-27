From: "gianmarcogg03" <gianmarcogg03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Isso cannot write to database despite permissions being correct
Date: Wed, 27 Dec 2023 23:25:16 +0000
Message-ID: <277199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277199
X-GitHub-Login: gianmarcogg03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Isso cannot write to the database despite the permissions for the database file and its parent directory being set correctly to the `isso` user with read and write permissions.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure Isso to fetch the database from a custom location.
2. Start the service.
3. Try posting a comment on the target site.

### Expected behavior
Isso should be able to write to the database and work properly.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/28053717/7defbe89-e5b0-4900-babf-a2bcd042e789)
![image](https://github.com/NixOS/nixpkgs/assets/28053717/d5daa235-87df-4f2e-aa90-69ea9ad5148b)

### Additional context
Another little issue is that the custom CSS I had when I still hosted Isso on another Debian server doesn't seem to work right, not sure if it's related to this problem or if it's a separate bug with the NixOS port of Isso.
![image](https://github.com/NixOS/nixpkgs/assets/28053717/04d28bc0-4576-47c7-a1d7-1d3d58ed8c88)

### Notify maintainers
@fgaz 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.3, NixOS, 23.11 (Tapir), 23.11.928.50aa30a13c4a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277199
