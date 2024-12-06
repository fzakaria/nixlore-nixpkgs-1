From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] maintainers: update GitHub names
Date: Fri, 06 Dec 2024 13:53:16 +0000
Message-ID: <362419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362419
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(continued from #362107)

It is important to have a usable mapping of maintainers -> GH handles to ping maintainers for reviews or bugs.

This PR updates all outdated GitHub names based on the provided ID (note: I only fixed the casing up to JanLikar). I have included the checking script.

For the affected entries, I checked that the ID is correct by looking at one of their PRs.
- nerdypepper https://github.com/NixOS/nixpkgs/pull/134110/files
- osener https://github.com/NixOS/nixpkgs/pull/5838/files
- oxapentane https://github.com/NixOS/nixpkgs/pull/195000/files
- paddygord https://github.com/NixOS/nixpkgs/pull/48214/files
- patricksjohnson https://github.com/NixOS/nixpkgs/pull/192643/files
- pawelpacana https://github.com/NixOS/nixpkgs/pull/14980
- realsnick https://github.com/NixOS/nixpkgs/pull/217725/files
- sanana https://github.com/NixOS/nixpkgs/pull/341087
- tomsiewert https://github.com/NixOS/nixpkgs/pull/179450/files
- voidIess https://github.com/NixOS/nixpkgs/pull/95422/files

The following maintainers were not found. Probably they should be removed.
- cyewashish (account deleted)
- galaxy (account deleted)
- hikari (account deleted https://github.com/NixOS/nixpkgs/pull/230512)
- infinitivewitch (account deleted?)
- liberatys (account deleted?)
- lw (account deleted?)
- mjanczyk (account deleted?)
- ne9z (account deleted https://github.com/NixOS/nixpkgs/pull/223712)
- snowflake (account deleted? https://github.com/NixOS/nixpkgs/commit/fb8efafdea75b)
- vector1dev (account deleted https://github.com/NixOS/nixpkgs/pull/235623)

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/362419
base-commit: b6aa3932ce2378307f72d10cbaa80f8af1545abc
