From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: taskwarrior3: 3.3.0 reports version as 3.2.0 & misses news
Date: Fri, 27 Dec 2024 02:15:52 +0000
Message-ID: <368467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368467
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Taskwarrior’s current version in nixos-unstable & master is called `3.3.0` and has its functional updates, but reports itself as `3.2.0` and is missing its news.

In technical terms: nixos-unstable currently references https://github.com/GothenburgBitFactory/taskwarrior/commit/dcbe916286792e6f5d2d3af3baab79918ebc5f71 while the official https://github.com/GothenburgBitFactory/taskwarrior/releases/tag/v3.3.0 references a following https://github.com/GothenburgBitFactory/taskwarrior/commit/1ee69ea2149c4e7af5b70e7ea1b90e346235b591 as its commit. See nixpkgs at time of writing: https://github.com/NixOS/nixpkgs/blob/d70bd19e0a38ad4790d3913bf08fcbfc9eeca507/pkgs/by-name/ta/taskwarrior3/package.nix#L24-L32

## Additional context

I think I saw a few packages in nixpkgs that test that `xyz --version` reports the same version as is declared in the nix file, such test might be helpful here as well. I do not remember a specific example.

## Notify maintainers

@MarcWeber @oxalica @mlaradji @doronbehar

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368467
