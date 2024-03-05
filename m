From: "illia-bobyr" <illia-bobyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [23.11] zoom-us: 5.16.6.24664 -> 5.17.5.2543
Date: Tue, 05 Mar 2024 01:26:00 +0000
Message-ID: <293383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293383
X-GitHub-Login: illia-bobyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Backport `zoom-us` changes from `master`.
I was not able to connect to some of our company meetings until I've upgraded to Zoom 5.17.
Was not able to use `5.17` from `unstable` as it has some versioning issue in the graphical libraries.  Zoom starts, but shows a blank window.

Backporting automatic updates:
```
> git log --oneline origin/release-23.11..origin/master pkgs/applications/networking/instant-messengers/zoom-us/
09c1e9 zoom-us: 5.17.1.1840 -> 5.17.5.2543
3753ca9 zoom-us: 5.16.10.668 -> 5.17.1.1840
40d826c zoom-us: 5.16.6.24664 -> 5.16.10.25689
```

## Things done

- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/293383
base-commit: 4d56ff08cf00686829f188d7fcc2f0ad4908c5bd
