From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `ociTools.buildContainer` sets unknown `platform` attribute in the config
Date: Fri, 23 Feb 2024 12:48:50 +0000
Message-ID: <290881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290881
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

At the moment, `ociTools.buildContainer` sets a [`platform` attribute](https://github.com/NixOS/nixpkgs/blob/b13bb492c717df11eaf63ad4af9a6d143b2fb8fa/pkgs/build-support/oci-tools/default.nix#L50-L52) in the container's config, but this isn't documented in the [1.0.0 spec](https://github.com/opencontainers/runtime-spec/blob/v1.0.0/spec.md) that it's supposed to follow.

I did some digging and found that this attribute existed as of 1.0.0-rc5, but was removed prior to the 1.0.0 release.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290881
