From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] docs: Fix some links
Date: Thu, 13 Feb 2025 20:17:14 +0000
Message-ID: <381845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381845
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discovered with

```
xrefcheck --mode local-only
```

and this as `.xrefcheck.yaml`:

```yaml
{
  "exclusions": {
    "ignoreRefsFrom": [
      "nixos/modules/**/*",
      "nixos/doc/**/*",
      "doc/**/*"
    ]
  },
  "scanners": {
    "anchorSimilarityThreshold": 0.5,
    "markdown": {
      "flavor": "GitHub"
    }
  }
}
```

In the future I'd like to have a CI check for this :)

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/381845
base-commit: fca650ed14e874f557247a4b97c460089fc35b0c
