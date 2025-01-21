From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking Issue: out-of-tree modules failing to build on Linux 6.13
Date: Tue, 21 Jan 2025 17:57:51 +0000
Message-ID: <375605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375605
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem Description
Since the Linux 6.13 upgrade, several out of tree modules have been failing to build with similar logs. Multiple issues have been filed thus far, and this is a helper issue to centralise the individual module reports.

Since the logs seem to be the same, it stands to reason that the cause of the build failure is the same, so hopefully there's a single solution for all of these issues. The PR author that will fix this issue can then easily link back to all of the individual issues.

## Issue List 

These issues fail with `mkdir: cannot create directory '.tmp_##': Permission denied`
- #375282
- #375439
- #375591
- #375641
- #375731
- #375737
- #375917

## Issue List (Other)

These issues fail with different logs, but all seem to be related to an incorrect working directory.
- #375730 
- #375801
- #375865

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/375605
