From: "lem0nbleach" <lem0nbleach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Logseq outputs error everytime the graph content is edited
Date: Fri, 13 Sep 2024 22:37:43 +0000
Message-ID: <341683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341683
X-GitHub-Login: lem0nbleach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Every time I edit something, anything, Logseq would jump an error notification.

### Steps To Reproduce
Edit any content in any graph.

### Expected behavior
Logseq does not output any error

### Screenshots
![image](https://github.com/user-attachments/assets/4f005c7f-4b56-49da-b70a-7016b26d7e02)

### Notify maintainers
@cheeseecake

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.50, NixOS, 24.11 (Vicuna), 24.11.20240910.1355a0c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/qpg5mwsind2hy35b9vpk6mx4jimnypw0-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341683
