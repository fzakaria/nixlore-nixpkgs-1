From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] doc: Test for broken URLs in `manpage-urls.json`
Date: Tue, 12 Dec 2023 15:11:03 +0000
Message-ID: <273773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273773
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- [x] Add `maintainers/scripts/doc/check-manpage-urls.py`
- [x] Fix broken manpage URLs
- [x] Document the script & its usage in `maintainers/scripts/README.md`


## Things done

- [x] Successfully run `check-manpage-urls.py` (on `x86_64-linux`)
- [x] Check with linter (`ruff`) and gradual type checker (`mypy`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).


---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/273773
base-commit: 4bfea513e208c4175fae8b59c0f94233b508c958
