From: "refaelsh" <refaelsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Org bullets.nvim
Date: Wed, 28 Aug 2024 19:40:42 +0000
Message-ID: <338009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338009
X-GitHub-Login: refaelsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

I want to add this plugin to `nixpkgs`: https://github.com/nvim-orgmode/org-bullets.nvim.
I followed this guide: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/vim.section.md#adding-new-plugins-to-nixpkgs-adding-new-plugins-to-nixpkgs.
Basically, I only did these 2 things as the guide said:
```bash
nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater add "[owner]/[name]"'
nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater --github-token=mytoken' # or set GITHUB_API_TOKEN environment variable
```

This is my first time doing this, so please forgive me if I made a huge boo-boo :-)

P.S.
A shoutout to the plugin's owner: @kristijanhusak.

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/338009
base-commit: 8f9e60a8003ad1ef7028d9cc6548f10a95d69373
