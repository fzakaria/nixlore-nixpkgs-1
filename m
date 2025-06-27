From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] workflows/labels: a few fixes
Date: Fri, 27 Jun 2025 07:19:24 +0000
Message-ID: <420455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420455
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This takes the 3 smaller fixes from #419878, because there is no need to wait merging them.

Also it tries to fix [random failures of the scheduled labels job](https://github.com/NixOS/nixpkgs/actions/workflows/labels.yml?query=event%3Aschedule%20is%3Afailure). Those happen a few times each day and each of them fails with a single HttpError of different sorts. I'm hoping that those would be caught by actions/github-script's `retries` option - and would work when retrying.

(I don't care much about those random failures in the log... but the annoying thing with a scheduled workflow is, that whoever touched it last will be *notified* about those failures. So I get multiple notifications each day for this...)

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/420455
base-commit: efa93a72fc82b178fb35bc8c26c3a17f9da79443
