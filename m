From: "thomas-zahner" <thomas-zahner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: supertag
Date: Sun, 24 Nov 2024 15:52:02 +0000
Message-ID: <358746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358746
X-GitHub-Login: thomas-zahner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *supertag*

## Build log

https://hydra.nixos.org/build/277565001/nixlog/1

## Additional context

As part of Zero Hydra Failures we looked at the supertag package. It fails to build because of an issue with glibc related to the bindgen dependency. We decided against patching the cargo lock, because the [repository](https://github.com/amoffat/supertag) itself is archived.

## Metadata

## Notify maintainers

@oxzi do you have an idea how this could be fixed?

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358746
