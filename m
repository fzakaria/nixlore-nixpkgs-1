From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: json-schema-for-humans
Date: Tue, 26 Nov 2024 13:25:04 +0000
Message-ID: <359286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359286
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. `cd nixpkgs`
2. `git checkout master` or `nixos-24.11`
1. `nix-build -A json-schema-for-humans`

## Build log

Build Log
```
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for json_schema_for_humans-1.0.3-py3-none-any.whl
  - markupsafe<3.0,>=2.0 not satisfied by version 3.0.2
```
## Additional context

Upstream automated update failed
- https://github.com/coveooss/json-schema-for-humans/pull/271

## Metadata

## Notify maintainers

@astro

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359286
