From: "0-a-9-5-6" <0-a-9-5-6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virt-manager: pytest in runtime closure
Date: Sun, 29 Sep 2024 01:28:10 +0000
Message-ID: <345212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345212
X-GitHub-Login: 0-a-9-5-6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Build `virt-manager` on `master` (a35ae0a257bcc20198a01808962c68af6cc06323) and when running `nix-tree $(realpath result)` I find `python3.12-pytest` in the runtime closure

### Steps To Reproduce

### Expected behavior
pytest shouldn't be a runtime dependency

### Screenshots

### Additional context

### Notify maintainers
@qknight @offlinehacker @fpletz @globin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/345212
