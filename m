From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grafana broken on `{aarch64, x864_64}-darwin`
Date: Mon, 03 Jun 2024 16:17:16 +0000
Message-ID: <316954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316954
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I understand that is [broken due to `util-linux` workaround](https://github.com/NixOS/nixpkgs/blob/dd4f5b7133c27c628cea26aee9dbe8342612620c/pkgs/servers/monitoring/grafana/default.nix#L159-L161). Creating this issue to see if we can find a solution for `darwin` too.

### Notify maintainers
@offlinehacker @fpletz @WilliButz @globin @Ma27 @Frostman

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316954
