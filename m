From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] maintainers/scripts/sha-to-sri: accept directories as arguments, document, minor fixes
Date: Fri, 13 Sep 2024 10:18:57 +0000
Message-ID: <341551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341551
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

In `maintainers/scripts`:
- [x] reformat and delint `sha-to-sri.py`
- [x] fix a file-descriptor leak
- [x] make `sha-to-sri.py` accept directories as parameters
- [x] document its use in `README.md`

## Things done

- [x] Tested basic functionality
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/341551
base-commit: 5de9753855ddc3e4485aa79fdac6ef803ea6b5f0
