From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libbpf_0: 0.8.1 -> 0.8.3
Date: Fri, 10 May 2024 12:37:33 +0000
Message-ID: <310572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310572
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

update libbpf_0: https://github.com/libbpf/libbpf/releases/tag/v0.8.3 (note there is no 0.8.2)
> Single fix (https://github.com/libbpf/libbpf/pull/795) on top of v0.8.1, fixing the name of bpf_program__pin_instance() API call, previously erroneously specified as bpf_object__pin_instance() in the code.

Since there is no auto-update this was half forgotten; it's just a symbol fix for 1.0-compat API but might as well take it before 24.05

(note I moved the file in #310571, but git should be smart enough to merge the two and there should be no problem going forward with both PRs. If a conflict does pop up because github merge isn't as good as native git I'll rebase.)

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/310572
base-commit: 90e835951a8cb6d4b003bacd1ed3284c3a0b9182
