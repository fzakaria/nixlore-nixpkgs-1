From: "HippieMitch" <HippieMitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `phpcbf` is now deprecated, use `php-codesniffer` instead which contains both `phpcs` and `phpcbf`.
Date: Wed, 28 Feb 2024 06:00:29 +0000
Message-ID: <292006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292006
X-GitHub-Login: HippieMitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After updating my flake.lock file on 02/27/2024 I'm unable to perform a nixos-rebuild without getting the error:

"`phpcbf` is now deprecated, use `php-codesniffer` instead which contains both `phpcs` and `phpcbf`"

I'm unable to see what is pulling this in so any advice on how to track this down would be helpful.

### Steps To Reproduce
Steps to reproduce the behavior:
1. In a terminal, execute a "nix flake update".
2. Attempt a nixos-rebuild.

### Expected behavior
I was expecting my system to rebuild without errors as I haven't changed anything since the last successful rebuild aside from my flake.lock file.

### Screenshots
![nixos-rebuild error](https://github.com/NixOS/nixpkgs/assets/72957198/95956608-08d0-45da-916a-ab3d30d0f296)



### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

![nix-info](https://github.com/NixOS/nixpkgs/assets/72957198/5350eb95-fd57-4439-a0cc-10b01155d8d7)


---


[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292006
