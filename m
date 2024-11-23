From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] transcode: drop
Date: Sat, 23 Nov 2024 09:34:51 +0000
Message-ID: <358364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358364
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The transcode homepage and repository are both gone.
There are only two users in nixpkgs:

1. k3b no longer depends on transcode: https://invent.kde.org/multimedia/k3b/-/merge_requests/50
2. dvd-slideshow: ping maintainer @robbinch

Fixes #369573

## Things done

- Built on platform(s)
  - [x] x86_64-linux (changes only affect wrappers)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/358364
base-commit: 6c7048f933394847c56a542c8b92e2cfab706a57
