From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_tshock_5.2.3_=E2=86=92_5.2.4?=
Date: Wed, 14 May 2025 19:43:19 +0000
Message-ID: <407142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407142
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Package name

tshock

### Upstream version

5.2.4

### Nixpkgs version

5.2.3

### Changelog

https://github.com/Pryaxis/TShock/releases/tag/v5.2.4

### Additional context

The console & chat is continuously informing everyone about the server's outdatedness:

```
The server is out of date. Latest version: 
TShock 5.2.4 for Terraria 1.4.4.9
```

I know that players on my server are looking forward to this fix in particular, so we can place pylons on the far-left side of the map: https://github.com/Pryaxis/TShock/commit/5236f442b47d93833dd21a340be08739e65f2b1d

(Might be useful to add a `passthru.updateScript` to allow basic update automation, and regularly run `nix-shell maintainers/scripts/update.nix --argstr maintainer YourMaintainerNameHere` on your system to check for updates that you need to attend to?)

### Notify maintainers

@ProggerX

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/407142
