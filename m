From: "TRPB" <TRPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add `initialHashedPasswordFile` option
Date: Mon, 18 Nov 2024 19:16:53 +0000
Message-ID: <357057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357057
X-GitHub-Login: TRPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

It's currently not possible to use agenix to control passwords in an impermanence setup as impermanence requires `initialHahedPassword` to be set. I'd like to make my config public on github but don't want to leak even the hashed password.

`hashedPasswordFile` already exists, we need an equivalent `initialHashedPasswordFile` to load the hashed password from a file instead of directly storing it in the nixos config.

I had a go at implementing it myself but in `modules/config/users-groups.nix` the values get written to `users-groups.json` which is presumably then read by something else, I can't find that something else so can't add the functionality :(

If anyone can point me to where that's read I can probably create a PR myself.

## Notify maintainers

@philiptaron

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357057
