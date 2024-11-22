From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failed to open/read local data from file/application (26)
Date: Fri, 22 Nov 2024 23:19:38 +0000
Message-ID: <358271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358271
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

After rebuilding my system, I get the following error and thousands alike:
```
warning: error: unable to download 'https://cache.nixos.org/134v1qhd8hcw02xymd2759a2x2y8yls4.narinfo': Failed to open/read local data from file/application (26); retrying in 314 ms
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. use current `master` and rebuild the system
2. try to build anything else

## Expected behavior

No error message

## Screenshots

## Additional context

current master used 39a771d25180e9889ec3ccb61c733d01696680ff

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 25.05 (Warbler), 25.05.20241122.300e140`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(gador): `""`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/55jcyrw47dp7lrzipkcmxhw7jydz32g4-source`

## Notify maintainers

@lovek323 (for curl)

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358271
