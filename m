From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildDartApplication's runtimeDependencies are not available in nix-shell
Date: Sun, 11 Feb 2024 09:41:05 +0000
Message-ID: <287980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287980
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When specifying [runtimeDependencies](https://github.com/NixOS/nixpkgs/blob/20f65b86b6485decb43c5498780c223571dd56ef/pkgs/build-support/dart/build-dart-application/default.nix#L27C3-L27C22) for a Dart application, they are added to `LD_LIBRARY_PATH` in the wrapper, but not in `nix-shell`, preventing the application from being run during development.

### Notify maintainers
@NixOS/flutter

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287980
