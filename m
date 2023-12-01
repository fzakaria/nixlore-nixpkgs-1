From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Use stable Nixpkgs URLs in release notes
Date: Fri, 01 Dec 2023 02:22:29 +0000
Message-ID: <271343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271343
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

In https://github.com/NixOS/nixpkgs/pull/268871 I added release notes for `lib`, but because the NixOS and Nixpkgs manuals are rendered separately, we can't link directly from one to the other. And because at the time NixOS wasn't released yet, I had to use links to the unstable manual.

Now that it's released, we can switch to the "stable" URLs instead. "stable" is in quotes because it's still an unstable URL which changes contents after every release.. https://nixos.org/manual/nixpkgs/stable/. This should be fixed another time.

But at least the release notes will point to the right manual for this release cycle with this PR.

## Things done

- [x] Built the release manual and checked that some links work.

I'll backport this manually

### Priorities

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/271343
base-commit: 54c8a156500d5c9b44294e1dab9bd930073721fb
