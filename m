From: "ISibboI" <ISibboI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add immich version configuration option
Date: Sat, 28 Sep 2024 07:38:38 +0000
Message-ID: <345040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345040
X-GitHub-Login: ISibboI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, immich does not expose a version field in NixOS. This means, that users always are forced to use the packaged version in NixOS. However, it is unclear how immich handles upgrades between far-away versions. Compare for example to nextcloud, which allows updates only one version at a time, and hence exposes a version field to allow the user to update gracefully.

Should immich do the same?

@jvanbruegge 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345040
