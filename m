From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: appimageTools.wrapType2: make overrideable
Date: Tue, 01 Oct 2024 15:19:08 +0000
Message-ID: <345717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345717
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be possible to override appimage packages generated with `appimageTools.wrapType2`. I'm thinking something analogous to `overridePythonAttrs`.

E.g. something like this should work:
```nix
arduino-ide.overrideAppimageAttrs { extraPkgs = pkgs: (arduino-ide.extraPkgs pkgs) ++ [ pkgs.python3 ]; }
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345717
