From: "este-rs" <este-rs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/2]_renoise:_3.3.2_=E2=86=92_3.4.3?=
Date: Sat, 02 Dec 2023 22:40:47 +0000
Message-ID: <271772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271772
X-GitHub-Login: este-rs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

It appears that the archive.org links for the older versions of renoise have vanished, breaking the package. I’ve updated the package to point to the newest version while also refurbishing the Nix expression responsible for fetching the right files from files.renoise.com and/or archive.org.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - (Other platforms do not apply; package is confined to x86_64-linux.)
- For non-Linux: Is sandboxing enabled in `nix.conf`?
  - [x] `sandbox = true`
- [ ] ~~Tested compilation of all packages that depend on this change using `nixpkgs-review`~~ (Couldn’t get it to work. With this said, `NIXPKGS_ALLOW_UNFREE=1 nix --impure build .#renoise` works fine.)
- [x] Tested basic functionality of `./result/bin/renoise`

### Priorities

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/271772
base-commit: 1e4701f8366cebd7a85aa9edc85a5fbcb61ef2e1
