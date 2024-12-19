From: "avanderbergh" <avanderbergh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: expressvpn service not starting
Date: Thu, 19 Dec 2024 05:17:00 +0000
Message-ID: <366428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366428
X-GitHub-Login: avanderbergh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The expressvpn service fails to start.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Enable `services.expressvpn.enable`

## Expected behavior

The service starts

## Screenshots

## Additional context

Here's the output:
```
cp: cannot stat '/host/etc/resolv.conf': No such file or directory
/etc/ OPEN ld.so.cache
cp: cannot create regular file '/host/etc/resolv.conf': No such file or directory
/etc/ CLOSE_NOWRITE,CLOSE ld.so.cache
cp: cannot create regular file '/host/etc/resolv.conf': No such file or directory
```
## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 25.05 (Warbler), 25.05.20241217.d3c42f1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/6zgbbqlr7nnfxpzkyj7fsl4fpg89jbw0-source`

## Notify maintainers

@Yureien
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366428
