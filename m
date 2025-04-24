From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] haskell-modules: keep things sorted
Date: Thu, 24 Apr 2025 16:41:40 +0000
Message-ID: <401492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401492
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggested to keep things sorted in main.yaml and was nerd-sniped by https://github.com/NixOS/nixpkgs/pull/400861#discussion_r2055818186.

Commits sorted (!) by potential controversy:
- Fixing the maintainer scripts to consistently sort "-" correctly and case-insensitively is a no-brainer.
- We already have a keep-sorted CI workflow, which we can make use of to keep the manually maintained `main.yaml` in order. I hope we can agree on that.
- The last commits about `configuration-common.nix` are kind of an experiment:
  - How much can keep-sorted do? (quite a lot)
  - Does this actually work? (let's see the number of rebuilds, hoping it to be 0)
  - Do we want something like that? You tell me!

When looking at a file like configuration-common.nix, I am always wondering: "OK, and where do I put my new stuff now?". This makes it 100% clear.

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/401492
base-commit: e2a42c12a331a3072d01a716cbf7e25b512d672b
