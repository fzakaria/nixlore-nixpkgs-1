From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Backport request: neovim-0.10.0
Date: Wed, 19 Jun 2024 15:06:24 +0000
Message-ID: <321051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321051
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It appears that the transition from neovim 0.9 to 0.10 has renamed the widely-used `vim.loop` Lua interface to `vim.uv`. Sadly, at least two plugins (`dropbar.nvim`, `neogit`) have transitioned to this new interface without allowing for a migration period.

While neovim 0.10 was only released in May, I believe this breakage might warrant backporting to 24.05.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321051
