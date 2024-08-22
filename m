From: "Kommynct" <Kommynct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tofi doesn't have a hook to clear the cache after installation of a new program
Date: Thu, 22 Aug 2024 00:29:00 +0000
Message-ID: <336432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336432
X-GitHub-Login: Kommynct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
if you use tofi and install something new, it doesn't appear in tofi-drun until you delete .cache/tofi-drun

This file should probably automatically be deleted every time a nixos build runs, and every time a new package is added to the system.

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336432
