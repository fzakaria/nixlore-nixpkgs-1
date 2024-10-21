From: "spdegabrielle" <spdegabrielle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Racket compiler unable to build executables because it is misclassified as interpreter?
Date: Mon, 21 Oct 2024 12:48:32 +0000
Message-ID: <350232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350232
X-GitHub-Login: spdegabrielle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Racket compiler is unable to build executables 
Is this because it is classified as an interpreter?

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/interpreters/racket/

### Steps To Reproduce

https://github.com/NixOS/nixpkgs/issues/11698

### Expected behavior

Successfully created executable

### Screenshots

https://github.com/NixOS/nixpkgs/issues/11698

### Additional context

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/interpreters/racket/default.nix

### Notify maintainers

@wahjava 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350232
