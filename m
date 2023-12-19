From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lack of QA for changes to `maintainers/maintainer-list.nix`
Date: Tue, 19 Dec 2023 13:22:32 +0000
Message-ID: <275410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275410
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The file `maintainers/maintainer-list.nix` seems to be randomly edited by committers who feel like doing so, thereby ignoring data protection laws governing some regions where our contributors come from (e.g. https://github.com/NixOS/nixpkgs/pull/178656, https://github.com/NixOS/nixpkgs/pull/272199, https://github.com/NixOS/nixpkgs/pull/273137 as of before the force-push) guidelines our community gave to itself (e.g. https://github.com/NixOS/nixpkgs/pull/275328, https://github.com/NixOS/nixpkgs/pull/275370). Having our community guidelines ignored at random lets NixOS look unprofessional and can scare away contributors and supporters. Having data protection laws ignored might even lead to expensive liabilities for the NixOS foundation, meaning that the money would be missing when paying for servers or incentivizing contributors. Therefore, there should be some QA when editing that file.

A straightforward suggestion regarding this would be to install one or more maintainers for that file itself. These would have to review any PRs touching it before merging would be allowed. The maintainers should provide evidence that they are aware of laws governing personal data in the different jurisdictions we work with, and aware of our community guidelines.

### Steps to reproduce

1. Wait
2. See commits happening where laws and/or community guidelines are being ignored

## Technical details

Not applicable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275410
