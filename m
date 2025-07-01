From: "michelealbrigo" <michelealbrigo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ghostty: slowdowns with kernel 6.15.4
Date: Tue, 01 Jul 2025 09:38:07 +0000
Message-ID: <421442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421442
X-GitHub-Login: michelealbrigo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Ghostty is really really (REALLY) slow with kernel 6.15.4.
Posting this just to save half an hour to those trying to debug the problem like I did this morning, since Ghostty team already knows that: https://github.com/ghostty-org/ghostty/issues/7724 (and for maintainers to keep an eye on updates to "fast track" or hold back).
Since it's not really a Nixpkgs issue, feel free to close it right away, and keep it for reference and documentation.

### Steps to reproduce

Upgrade a nixos-unstable to current - 3016b4b as of 20250701 (https://github.com/NixOS/nixpkgs/commit/3016b4b15d13f3089db8a41ef937b13a9e33a8df) with kernel 6.15.4, and try to use Ghostty. Then fallback to any other terminal you have installed, out of despair.

### Expected behaviour

Ghostty running smoothly as usual

### Additional context

Since this seems to be due to a kernel-level change, other packages doing the same calls as Ghostty might be impacted: https://x.com/axboe/status/1939439895589933269

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.15.4, NixOS, 25.11 (Xantusia), 25.11.20250630.3016b4b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `""`
 - nixpkgs: `/nix/store/h2bn031b0fj0ymv9v7bv5rcdjx58y2l9-source`

### Notify maintainers

@jcollie @pluiedev @getchoo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/421442
