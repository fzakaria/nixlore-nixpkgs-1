From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wechat-uos: IM is broken on specific DE
Date: Thu, 11 Apr 2024 07:16:59 +0000
Message-ID: <303295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303295
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This is a bug tracker for im issue on https://github.com/NixOS/nixpkgs/pull/293730/. Please report further issues here. DO NOT report on merged / closed pull request.

For anyone who is interested in trouble shooting, you may also want to check out https://github.com/NixOS/nixpkgs/pull/303301, which may helps to fix this issue.

Known problematic DE:
- [ ] Hyperland / Wayland https://github.com/NixOS/nixpkgs/pull/293730/#issuecomment-2046995257

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open `wechat-uos`
2. Cannot input using fcitx5 / ibus / ...

### Expected behavior
IM should be working on `wechat-uos`.

### Notify maintainers
@pokon548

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
GitHub: https://github.com/NixOS/nixpkgs/issues/303295
