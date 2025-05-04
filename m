From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows/backport: add "has: port to stable" label on success
Date: Sun, 04 May 2025 15:37:11 +0000
Message-ID: <404142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404142
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows filtering for PRs with a backport label, but without the "has: port to stable" label to find those which need to be manually acted on.

Resolves #325359

Note: I wondered whether we need to somehow label already existing PRs retroactively to make use of this - but that's not the case once we flip the page to 25.05. With the new 25.05 backport labels, we won't filter for older PRs anyway, so this should work as is.

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/404142
base-commit: f266c5f71dbedf041afcc27075b057e443bfd871
