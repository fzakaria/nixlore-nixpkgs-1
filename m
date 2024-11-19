From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ollama does not use gpu acceleration on 7900xtx
Date: Tue, 19 Nov 2024 18:00:48 +0000
Message-ID: <357345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357345
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

## Steps To Reproduce

Steps to reproduce the behavior:

1. I removed all overrides from my 5700xt
2. rebuilt still with `config.rocmSupport = true;`
3. see in btop that my cpu is being pegged

## Expected behavior

For acceleration to just work because this is an officially supported card by amd.

## Screenshots

## Additional context
`ollama version is 0.1.38`
Using nixos 24.11 to my knowledge.

## Metadata

## Notify maintainers

@abysssol @dit7ya  @elohmeier

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357345
