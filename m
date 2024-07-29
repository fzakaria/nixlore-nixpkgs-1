From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome.gnome-software: Failed to download screenshot
Date: Mon, 29 Jul 2024 20:38:43 +0000
Message-ID: <330932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330932
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

When opening the GNOME Software and selecting any app that has a screenshot it fails to load the screenshot and in the logs it says that TLS support is not available
```
jul 29 17:32:46 riverwood .gnome-software[3202943]: Failed to download screenshot: Suporte TLS não disponível
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. nix run nixpkgs#gnome.gnome-software
2. Open any app page
3. Realize that screenshots are broken and journalctl has some `Failed to download screenshot` yellow messages

### Expected behavior
Screenshots loading properly

### Screenshots
![image](https://github.com/user-attachments/assets/4e7176b2-a15f-45db-b88c-f8185d4f884a)

### Additional context
Can be replicated in latest master

### Notify maintainers
@NixOS/gnome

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
GitHub: https://github.com/NixOS/nixpkgs/issues/330932
