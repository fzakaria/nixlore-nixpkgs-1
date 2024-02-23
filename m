From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update `ociTools.buildContainer` to the newest OCI runtime spec
Date: Fri, 23 Feb 2024 12:51:27 +0000
Message-ID: <290882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290882
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ociTools.buildContainer` currently follows the 1.0.0 spec (see #290881 for a slight deviation from that spec). However, the latest runtime spec is at 1.2.0.

I haven't done the effort to see what changed and what should change in the code to follow the latest spec, but this issue serves as a way to track this work for whoever decides to take it on.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290882
