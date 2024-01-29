From: "gaykitty" <gaykitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OverlayFS systemd mounts fail to reload
Date: Mon, 29 Jan 2024 17:13:21 +0000
Message-ID: <284808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284808
X-GitHub-Login: gaykitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

When a systemd mount configured through NixOS changes NixOS attempts to "reload" the mount. This operation fails for OverlayFS mounts; they must be restarted.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create an OverlayFS systemd mount
2. Apply config
3. Modify that OverlayFS systemd mount
4. Apply config
5. Reloading the mount fails

### Expected behavior

The mount should be updated successfully

### Additional context

This may be considered an upstream bug. I don't know why OverlayFS mounts seem to not like being reloaded.

### Notify maintainers

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.13, NixOS, 23.11 (Tapir), 23.11.20240124.a77ab16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05"`
 - channels(sasha): `"nixos, nixpkgs"`
 - nixpkgs: `/home/sasha/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284808
