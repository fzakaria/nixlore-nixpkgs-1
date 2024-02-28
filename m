From: "U2C9727A4" <U2C9727A4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: tcmalloc issue in older native source games
Date: Wed, 28 Feb 2024 18:44:44 +0000
Message-ID: <292139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292139
X-GitHub-Login: U2C9727A4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In nixos-unstable, steam games (specifically TF2) has been unable to launch. rolling back to an older generation fixes the issue.
### Steps To Reproduce
Steps to reproduce the behavior:
idk, Perhaps a recently updated package is causing it?

### Expected behavior
The game was supposed to launch properly, But it didnt.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.77, NixOS, 24.05 (Uakari), 24.05pre584422.a4d4fe8c5002`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292139
