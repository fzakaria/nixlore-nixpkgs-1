From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rename `wrapGAppsHook` to `wrapGAppsHook3`
Date: Sat, 13 Apr 2024 23:21:55 +0000
Message-ID: <303921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303921
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Created from a comment in https://github.com/NixOS/nixpkgs/pull/302599#issuecomment-2043417260.

There is a specific `wrapGAppsHook4` for GTK 4. `wrapGAppsHook` brings GTK 3, so renaming it would make it easier for users to understand which version of the GTK they're getting with the hook they're using.

According to the comment in the PR above, it might be best to wait until #291339 is merged to avoid conflicts.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303921
