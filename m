From: "Ladas552" <Ladas552@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Helix causes Illegal instruction on aarch64-linux
Date: Sun, 12 Jan 2025 02:57:41 +0000
Message-ID: <373101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373101
X-GitHub-Login: Ladas552
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
Attempt to use `hx` 25.01 results in `Illegal instruction` error on aarch64-linux host

## Steps to reproduce

Steps to reproduce the behavior:

1. build helix from nixpkgs
2. run `hx`

## Expected behavior
Helix should open new scratch buffer

## Screenshots

## Additional context
Encountered on nix-on-droid host, because I don't have other ARM hosts.
Helix flake master branch works as expected on the aarch64-linux host

## Metadata
```sh
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 4.14.180-perf+`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.3`
 - nixpkgs: `/nix/store/v0g0bxsd5gw6k0jz2855f8h7l1218925-source`
```
## Notify maintainers

@danth, @yusdacra, @zowoq
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373101
