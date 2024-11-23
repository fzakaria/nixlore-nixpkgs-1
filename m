From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildFHSEnv: `meta.mainProgram` is not set
Date: Sat, 23 Nov 2024 08:26:21 +0000
Message-ID: <358345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358345
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The `meta.mainProgram` attribute is not set for the result of `buildFHSEnv`. I think it should be set. I tried to fix this by adding `meta.mainProgram = name;` below [this line](https://github.com/NixOS/nixpkgs/blob/0c8d661707ee8a49f8fad5226bb04ae9fd4ff8db/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix#L188), but that does not seem to work.

## Notify maintainers

@K900 @SuperSandro2000 @Atemu

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358345
