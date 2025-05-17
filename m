From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows/periodic-merge: set custom name for haskell-updates merge
Date: Sat, 17 May 2025 13:09:37 +0000
Message-ID: <407948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407948
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The simple name can lead to [confusion](https://github.com/NixOS/nixpkgs/pull/404362#issuecomment-2886837675). Adding an explicit override to make it more clear.

While this is less confusing, the problem with the longer title is this:

![2025-05-17T15:08:12,859185149+02:00](https://github.com/user-attachments/assets/44640a3b-b751-429b-8b51-be5f399f4c08)

We can't even see the `haskell-updates` part.

## Things done

- [x] Tested in my fork.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/407948
base-commit: f8e91921e76536a5f559da04ed3dfdc71f0015cd
