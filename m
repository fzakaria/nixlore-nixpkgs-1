From: "dezren39" <dezren39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: package-version-server
Date: Tue, 31 Dec 2024 09:17:47 +0000
Message-ID: <369610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369610
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Project description

https://github.com/zed-industries/package-version-server

package-version-server needs to be stubbed in order to work for zed. zed shows an error whenever you open certain files due to missing a nixpkg version of the language server. i'm unsure if this needs to be part of the zed package but i'd guess it would be.

```
Language server error: package-version-server

oneshot canceled
-- stderr--
Could not start dynamically linked executable: /home/user/.local/share/zed/languages/package-version-server/package-version-server-v0.0.7
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```

## Metadata

* homepage URL:
* source URL: https://github.com/zed-industries/package-version-server
* license: mit
* platforms: unix, linux, darwin, ...

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369610
