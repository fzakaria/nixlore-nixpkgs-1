From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.z3: rename to python3Packages.z3-solver
Date: Sun, 03 Dec 2023 19:37:07 +0000
Message-ID: <271918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271918
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I was using [pyproject.nix](https://github.com/nix-community/pyproject.nix) to package a project, in the `pyproject.toml`:
```toml
[project]
dependencies = ["z3-solver"]
```
Resulted in: `error: attribute 'z3-solver' missing`.

After some digging, I found the official name for z3 is z3-solver on pypi, and it's z3 here on nixpkgs. According to [python contributing guidelines](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines), I think it'd be better to follow the naming on pypi:

z3 (Backup ZFS snapshots to S3): <https://pypi.org/project/z3/>

z3-solver (an efficient SMT solver library): <https://pypi.org/project/z3-solver/>

### Notify maintainers

@thoughtpolice @ttuegel

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271918
