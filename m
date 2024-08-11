From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: etc.overlay: target busy when switching to new generation
Date: Sun, 11 Aug 2024 22:05:49 +0000
Message-ID: <333999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333999
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I set `etc.overlay.enable = true` and rebooted, all went fine.
When rebuilding and switching though, I get this error and I still have the old etc:
```
activating the configuration...
sops-install-secrets: Imported /vol/persisted/etc/ssh/ssh_host_ed25519_key as age key with fingerprint age1wx4she9g909lpkey4lfyxxpuxucws6zmd6z3kuau8n9hgs5l9f9q6kes69
NixOS system closure diff:
nixos-system-framework: 20240809.5e0ca22.20240811.dirty → 20240809.5e0ca22.20240811.2c74f37
remounting /etc...
Moving mount
Mounting beneath top mount
Attaching mount /tmp/tmp.Ws0BySdzFU -> /etc
Moving single attached mount
umount: /etc: target is busy.
Activation script snippet 'etc' failed (32)
```
### Notify maintainers

@nikstur

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333999
