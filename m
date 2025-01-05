From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: cryptomator-cli
Date: Sun, 05 Jan 2025 13:17:07 +0000
Message-ID: <371131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371131
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Project description

This is a cli for the popular Cryptomator project's vaults. Until recently, it was not recommended for general use by the developers, but that seems to have changed with the newest release.

From the [0.6.0 release notes:](https://github.com/cryptomator/cli/releases/tag/0.6.0)

> What's Changed? ✨EVERYTHING ✨
>
> This is the first stable release of the refactored Cryptomator CLI project.
> Modern ⚡
>
> The CLI app is based now on the modern and easy to use [picocli](https://picocli.info/) project. With this change, the CLI offers standard options like --help or --version, is easy to extend and ready for a even brighter future (GraalVM 👀 )
> Stable 🪨
>
> Under the hood Cryptomator CLI uses the exact same libraries as Cryptomator, benefitting from its long development history and mature cryptographic and os-integration libraries.
> Easy 🪶
>
> The CLI just has to be download, extracted and is ready to run. It is self explanatory (use the --help option!) and offers a simple, but fast way to automate your daily work with vaults.
>
> For more information read the [README](https://github.com/cryptomator/cli/blob/0.6.0-beta1/README.md).
>
> Full Changelog: https://github.com/cryptomator/cli/compare/0.5.1...0.6.0
>

## Metadata

* homepage URL: https://github.com/cryptomator/cli
* source URL: https://github.com/cryptomator/cli
* license: AGPLv3
* platforms: linux, linux-aarch64, darwin, darwin-arm64

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371131
