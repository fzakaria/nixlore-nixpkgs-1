From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Not propagating python by default when using buildPythonApplication
Date: Wed, 04 Dec 2024 06:01:01 +0000
Message-ID: <361662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361662
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

For example, if I want to create a python devShell, I add python along with a couple of python modules, then I want to add a python tool, say `black`, and there will be two `python` executables, because `black` propagates one. If they are different python versions, there will be problems.

However, as we are already patching python shebang, and we are also wrapping python scripts, is propagating really important here?

---

@mweinelt @natsukium @fabaff 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361662
