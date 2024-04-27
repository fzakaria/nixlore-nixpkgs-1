From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maintainers: remove fogti
Date: Sat, 27 Apr 2024 13:05:56 +0000
Message-ID: <307208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307208
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This essentially echos the sentiment of #306702, #307173, #307186.
Recent controversies, the debate around moderation and around the Andur'l sponsorship has made it apparent that I don't want to be part of this community anymore.  The problems around the maintenance of the Nix package manager were apparent to me for a long time, and sufficed for me to try to build my own similar systems (see also [RIIR Nix](https://riir-nix.github.io/)). This collection of problems and their history first somewhat drove me away from this, it now becomes apparent that I don't want to return given these circumstances.

Feel free to remove the following packages, which were essentially personal tools:
- `apc-temp-fetch`: this is outdated anyways, it needs `flit` to build now, see also: https://github.com/fogti/portage-zscheile/blob/53bcaab3e9c92a0fe63194f548b146b1df12814f/net-analyzer/APC-Temp-fetch/APC-Temp-fetch-0.0.9.ebuild
- `libowlevelzs`
- `zs-apc-spdu-ctl`
- `zs-wait4host`
- `zstxtns-utils`

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/307208
base-commit: 1a462800bf6640bf5c02856ce20044020597eec3
