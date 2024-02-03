From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: development/tools/devpi-server: No module named 'py'
Date: Sat, 03 Feb 2024 21:31:18 +0000
Message-ID: <286156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286156
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Devpi server seems to be missing its `py>=1.4.23` dependency

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `devpi-server --help` from c002c6aa977ad22c60398daaa9be52f2203d0006

### Screenshots
```shell
$ nix-shell -p devpi-server --run "devpi-server --help"
Traceback (most recent call last):
  File "/nix/store/wxx4bj7cxb9a2znqrxq0dljx48c77m0q-devpi-server-6.9.2/bin/.devpi-server-wrapped", line 6, in <module>
    from devpi_server.main import main
  File "/nix/store/wxx4bj7cxb9a2znqrxq0dljx48c77m0q-devpi-server-6.9.2/lib/python3.11/site-packages/devpi_server/main.py", line 11, in <module>
    import py
ModuleNotFoundError: No module named 'py'
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

@makefu

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286156
