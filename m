From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `vscode-fhs` starts with wmclass set as `code-url-handler`
Date: Mon, 23 Sep 2024 19:23:04 +0000
Message-ID: <344035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344035
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
VSCode starts with its wmclass set wrong, which causes various bugs like being unable to be pinned to the dash, and opening new windows under a separate icon instead of under its "main" icon.

![image](https://github.com/user-attachments/assets/348cbe92-71c6-42e6-921e-f5a80f83a09a)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open VSCode
2. Try to pin it
3. Open a window

### Expected behavior
VSCode should be able to be pinned, and windows should nest under the icon properly.

### Additional context
See: https://github.com/VSCodium/vscodium/issues/1414 and https://github.com/microsoft/vscode/issues/129953 for the same issue. I am assuming this also affects the `vscode`, `vscodium` and `vscodium-fhs` NixOS packages.

The Microsoft issue contains references to workarounds/fixes/patches.

### Notify maintainers
@eadwu
@Synthetica9
@bobby285271
@Enzime

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344035
