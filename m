From: "jech" <jech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Galene: pleae don't require a cert
Date: Fri, 15 Nov 2024 13:10:24 +0000
Message-ID: <356170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356170
X-GitHub-Login: jech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The NixOS packaging of Galene requires the system administator to provide a certificate: https://github.com/NixOS/nixpkgs/blob/7eee17a8a5868ecf596bbb8c8beb527253ea8f4d/nixos/modules/services/web-apps/galene.nix#L120

It turns out that Galene does not require a certificate: if no certificate is provided, Galene will generate an in-memory self-signed cert.  While a "real" certificate is obviously better, running Galene with no certificate is convenient for testing.

Please allow running Galene with no certificate and without the `-insecure` flag, just display a warning to the system administrator in that case.

## Steps To Reproduce

I do not run NixOS myself (I'm the upstream author), and hence cannot provide steps to reproduce.

## Expected behavior

If no certificate is provided, Galene prints a warning and generates a self-signed certificate.

## Notify maintainers

@rgrunbla

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356170
