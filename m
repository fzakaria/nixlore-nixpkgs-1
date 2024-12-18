From: "k3d3" <k3d3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: claude-desktop
Date: Wed, 18 Dec 2024 16:17:47 +0000
Message-ID: <366213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366213
X-GitHub-Login: k3d3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Project description

Claude is a ChatGPT-like website (at https://claude.ai/) by Anthropic for interacting with the Haiku, Sonnet, and Opus LLMs.

Anthropic also makes a desktop application with some extra features like support for the Model Context Protocol (MCP), however the desktop application is released only for Windows and Mac.

Since the application is Electron, though, it's quite feasible to repackage it for Linux, and I've actually already made a Nix package for it here: https://github.com/k3d3/claude-desktop-linux-flake/blob/main/pkgs/claude-desktop.nix

Unfortunately I have no idea what the requirements are for inclusion to nixpkgs, or if this is the kind of package that would be included into nixpkgs in the first place. That's why I've made this as a package request, instead of a pull request.

I did at least try to use the nixpkgs functions (like e.g. makeDesktopItem) and make it look as similar to existing nixpkgs packages as possible, however I don't know if the buildPhase/installPhase sections are good as-is, or if they should be split into separate phases.

![396733677-93080028-6f71-48bd-8e59-5149d148cd45](https://github.com/user-attachments/assets/70132924-ccc3-40a9-b78e-e31106be2962)

## Metadata

* homepage URL: https://claude.ai/download
* source URL: N/A
* license: unfree
* platforms: unix

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366213
