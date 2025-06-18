From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] workflows/labels: manage first-time contribution labels
Date: Wed, 18 Jun 2025 17:34:29 +0000
Message-ID: <417916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417916
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A mixed bag of labels:
- Refactored the handling of labels. They are now managed in "object-style", which imho is much more readable and maintainable. Also we save some API calls if we need to remove many labels.
- Just because we can, I added code to manage the `12. first-time contribution` label. This is currently managed by a bot run by NixOS/infra. Since this is dead simple, the two bots would not really conflict.. but there's one inconsistency that becomes visible in the code quickly: This label has too much whitespace! We could change it to `12.first-time contribution` *with* this PR - and then shutdown the other bot. This should give a seamless transition.

## Things done

- [x] Tested in my fork, as much as I can test the basics. So essentially only a basic run with syntax.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/417916
base-commit: 26968ae5937d4fb66681028da52fc2fa02276284
