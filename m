From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: passage is unable to copy to clipboard on macOS
Date: Mon, 30 Dec 2024 07:10:40 +0000
Message-ID: <369314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369314
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

On macOS, `passage` is not able to copy passwords to clipboard with `--clip`/`-c` option.

## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix shell nixpkgs#passage`
2. `echo "hello" | passage insert blah`
3. `passage -c hello`

## Expected behavior

"hello" should be copied to clipboard.

Actual behavior is that passage *says* that it copied password to clipboard but it didn't.

## Additional context

This problem does not exist for password-store (which passage was forked from), so my understanding is that this is a packaging bug.

## Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.10`
 - channels(rasen): `"darwin, home-manager, nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/rasen/.nix-defexpr/channels/nixpkgs`

## Notify maintainers

@KAction @Ma27

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369314
