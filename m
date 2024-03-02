From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/dokuwiki: uses deprecated `isCoercibleToString`
Date: Sat, 02 Mar 2024 13:22:35 +0000
Message-ID: <292788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292788
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The dokuwiki module uses the deprecated `lib.strings.isCoercibleToString` function, which causes a warning on build:
```
trace: warning: lib.strings.isCoercibleToString is deprecated in favor of either isStringLike or isConvertibleWithToString. Only use the latter if it needs to return true for null, numbers, booleans and list of similarly coercibles.
```
https://github.com/NixOS/nixpkgs/blob/81693fc4b3cd591709e60924e6df035f6a4b51ed/nixos/modules/services/web-apps/dokuwiki.nix

### Notify maintainers

@1000101 @onny @dali99 @e1mo

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292788
