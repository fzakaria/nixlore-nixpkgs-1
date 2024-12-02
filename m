From: "da-am" <da-am@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nice-dcv-client fails
Date: Mon, 02 Dec 2024 15:56:38 +0000
Message-ID: <361129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361129
X-GitHub-Login: da-am
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

First time reporting a bug here so let me know if I missed anything:
I tried to install nice-dcv-client and it fails with "error: auto-patchelf could not satisfy dependency libcrypto.so.1.1" and
"error: auto-patchelf could not satisfy dependency libssl.so.1.1"

## Steps To Reproduce

Steps to reproduce the behavior:

1. nix-shell -p nice-dcv-client

## Expected behavior

Install nice-dcv-client

## Additional context

It fails on both 24.05 and 24.11.

## Metadata

 - host os: `Linux 6.6.52, NixOS, 24.05 (Uakari), 24.05.6850.7e1ca67996af`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos

## Notify maintainers

@rmcgibbo
@jtojnar

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361129
