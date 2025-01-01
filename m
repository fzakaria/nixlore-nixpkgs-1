From: "Doublonmousse" <Doublonmousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rnote package : settings are not saved
Date: Wed, 01 Jan 2025 13:57:11 +0000
Message-ID: <369962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369962
X-GitHub-Login: Doublonmousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

From https://github.com/flxzt/rnote/issues/1339
The NixOS package does not save settings

## Steps To Reproduce

Steps to reproduce the behavior:

1. Launch rnote
2. Change settings (pen size, colors, page format ...) 
3. Close rnote, open it up again and see settings revert to previous defaults

## Expected behavior

The settings should be saved and persist between sessions.

## Additional context

See the linked issue on the main rnote repository

## Metadata

For now I'm reporting from the rnote issue, should I ask for this info ?

## Notify maintainers

@dotlambda
@gepbird
@yrd

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369962
