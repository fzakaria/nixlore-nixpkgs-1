From: "Kommynct" <Kommynct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: proton-ge isn't automatically installed to steam
Date: Mon, 16 Dec 2024 05:02:59 +0000
Message-ID: <365497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365497
X-GitHub-Login: Kommynct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

If you install proton-ge-bin as an extracompatpackage for steam, it doesn't do anything

## Steps To Reproduce

Steps to reproduce the behavior:

programs.steam.extraCompatPackages = with pkgs; [ proton-ge-bin ];

go to steam settings > compatibility, notice proton-ge isn't listed

## Expected behavior

the most recent version of proton-ge should be listed as a compatibility tool. If that's not how that works, then the documentation needs updated, i got this information from: https://wiki.nixos.org/wiki/Steam

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365497
