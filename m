From: "giggio" <giggio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kde: `warning: qt6Packages.stdenv is deprecated. Use stdenv instead.`
Date: Mon, 06 Jan 2025 20:49:44 +0000
Message-ID: <371551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371551
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When building with latest unstable we get this warning:

```
trace: evaluation warning: qt6Packages.stdenv is deprecated. Use stdenv instead.
```

## Steps To Reproduce

Steps to reproduce the behavior:

1. Build latest unstable

## Expected behavior

No warning.

## Screenshots

N/A

## Additional context

I searched and found `kde` package is using it:

https://github.com/NixOS/nixpkgs/blob/53e8893949ca9918ee311d30091886982690f51b/pkgs/kde/default.nix#L70-L71

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-51-generic, Ubuntu, 24.04.1 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/giggio/.nix-defexpr/channels/nixpkgs`

## Notify maintainers

I couldn't find maintainers at `kde/default.nix`.

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371551
