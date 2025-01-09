From: "ElrohirGT" <ElrohirGT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wezterm 20240203-110809-5046fc22: App starts but doesn't display text on the screen, instead everything is just squares
Date: Thu, 09 Jan 2025 01:22:30 +0000
Message-ID: <372263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372263
X-GitHub-Login: ElrohirGT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I have a [NixOS setup](https://github.com/ElrohirGT/ConfigurationFiles) and I've been trying ghostty for a while now, decided to try out wezterm again and when I tried to run it, it can't display text for some reason! Instead the screen looks like this:

![image](https://github.com/user-attachments/assets/07b0db91-6f7c-48c5-a9ce-b876ceb1ecd4)

If I try to write something with the keyboard, it just keeps adding square characters. I previously installed it on my system and worked without issue but that was when I still had NixOS 23.11.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Install wezterm from the stable NixOS 24.11
2. Launch it

## Expected behavior

I expected the application to display the normal text when you enter the terminal.

## Screenshots

## Additional context

I tried to install it from both, Home Manager and my Configuration.nix. Both deal the same result even after rebooting the system.

## Metadata

## Notify maintainers

@mimame @SuperSandro2000
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372263
