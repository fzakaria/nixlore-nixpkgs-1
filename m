From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Exporting Logseq Graphs for Publications Gives EACCESS Error
Date: Thu, 26 Oct 2023 00:55:30 +0000
Message-ID: <263480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263480
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
"Export graph" -> "Export public pages" gives an EACCESS error. This does not occur on other operating systems, and the same issue occurred when my friend tried on her NixOS PC.

### Steps To Reproduce
1. Click "..." in the top right.
2. Click "Export graph".
3. Click "Export public pages".
4. Export wherever you see fit (I used ~/Downloads).

### Expected behavior
You will get an EACCESS error.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/95144826/c230884e-9ad5-4d68-af42-13f3332832fb)

### Additional context
N/A.

### Notify maintainers
![image](https://github.com/NixOS/nixpkgs/assets/95144826/5eff81f4-3d3a-4a24-aaf7-7b8355cd9e4a)

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7, NixOS, 23.11 (Tapir), 23.11.20231019.7c9cc5a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263480
