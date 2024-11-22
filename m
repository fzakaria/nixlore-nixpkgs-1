From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gradle: Log message about missing libudev
Date: Fri, 22 Nov 2024 15:25:14 +0000
Message-ID: <358166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358166
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Starting with Gradle 8.11 (?) I see a warning when a new daemon is started:
```
Did not find udev library in operating system. Some features may not work.
Disk Store information requires libudev, which is not present.
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. Run a build with Gradle 8.11

## Expected behavior

No warning about this? I can see how this could be fixed for the Gradle package in nixpkgs. Most people however use Gradle wrapper, so they seldom call the Gradle that was installed on the system. Not sure if it's possible to fix this use case.

## Screenshots

## Additional context

## Metadata

## Notify maintainers

@liff

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358166
