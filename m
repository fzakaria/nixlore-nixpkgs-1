From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Difficult NixOS installation if you want to customize btrfs subvolumes
Date: Mon, 27 May 2024 11:00:55 +0000
Message-ID: <315059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315059
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I recently installed NixOS using the graphical installer and it worked pretty well.

Now I'm trying to install on another machine where I want a slightly more customized disk layout, which is similar to https://wiki.nixos.org/wiki/Btrfs#Configuration

The graphical installer has no notion of btrfs subvolumes, and thus it becomes very complex to configure.


### Expected behavior
Some graphical way to configure btrfs subvolumes during nixos install.

### Additional context
As a comparison, the Fedora installer makes this much easier. It is based on Blivet-GUI, not on Parted. FWIW there's no Blivet GUI package on NixOS.


---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315059
