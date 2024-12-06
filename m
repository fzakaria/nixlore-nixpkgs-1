From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python312Packages.scalene: 1.5.47 -> 1.5.49
Date: Fri, 06 Dec 2024 19:00:29 +0000
Message-ID: <362531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362531
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Changes

[Improved performance and accuracy, improved JAX & PyTorch profiling](https://github.com/plasma-umass/scalene/releases/tag/v1.5.49)
Repository: [plasma-umass/scalene](https://github.com/plasma-umass/scalene) · Tag: [v1.5.49](https://github.com/plasma-umass/scalene/tree/v1.5.49) · Commit: [c9b5ac7](https://github.com/plasma-umass/scalene/commit/c9b5ac7ec4bf015476d9bc6a6f4e70d488e7c005) · Released by: [emeryberger](https://github.com/emeryberger)

What's Changed
Performance and Correctness
Fix line invalidation speed by [@sternj](https://github.com/sternj) in [#891](https://github.com/plasma-umass/scalene/pull/891)
Disable JITs in JAX and PyTorch to enable effective profiling by [@emeryberger](https://github.com/emeryberger) in [#892](https://github.com/plasma-umass/scalene/pull/892)
Minor changes
Linted JS code, packaged Prism by [@emeryberger](https://github.com/emeryberger) in [#884](https://github.com/plasma-umass/scalene/pull/884)
Refactoring js by [@emeryberger](https://github.com/emeryberger) in [#885](https://github.com/plasma-umass/scalene/pull/885)
More refactoring by [@emeryberger](https://github.com/emeryberger) in [#886](https://github.com/plasma-umass/scalene/pull/886)
Persistence refactoring by [@emeryberger](https://github.com/emeryberger) in [#887](https://github.com/plasma-umass/scalene/pull/887)
Optimization refactoring by [@emeryberger](https://github.com/emeryberger) in [#888](https://github.com/plasma-umass/scalene/pull/888)
Cruft removal. by [@emeryberger](https://github.com/emeryberger) in [#890](https://github.com/plasma-umass/scalene/pull/890)
Full Changelog: [v1.5.48...v1.5.49](https://github.com/plasma-umass/scalene/compare/v1.5.48...v1.5.49)

## Testing
* Built on linux-x86_64
* All tests pass
* Minor update, no release notes needed

---
GitHub: https://github.com/NixOS/nixpkgs/pull/362531
base-commit: a8f699a5730ad69748b67c4f8aef78a23f4767d3
