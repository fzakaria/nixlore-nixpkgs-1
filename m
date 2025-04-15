From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] haskell.packages.ghc92.haskell-language-server: remove at 2.10.0.0
Date: Tue, 15 Apr 2025 17:04:40 +0000
Message-ID: <398916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398916
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~First 6 commits are from #398668.~~

HLS 2.10.0.0 dropped support for GHC 9.2, so let's remove that. I kept hlint, though, because it's just a quick downgrade to the same version we use for GHC 9.4.

I rewrote the comments in main.yaml. We could think about removing some of those things, because they are not needed anymore for HLS on GHC 9.2 - although, why break packages that build there this way? So I just remove the references to HLS, which were outdated.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/398916
base-commit: e9a85eac2ca9713ddd3e0a208c0cbfdb64764c51
