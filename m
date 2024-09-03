From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Release Schedule for 24.11
Date: Tue, 03 Sep 2024 02:54:32 +0000
Message-ID: <339153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339153
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

| | Date | Branches Affected | Events |
|-|--------|----------------------------|------------|
|✔️ | Sep, 27 | - | Ask ecosystems for desired changes, in "Feature Freeze" |
|✔️ | Oct, 11 | All branches | Restrict breaking changes to Release Critical Packages |
|✔️ | Oct, 25 |All branches| Restrict all breaking changes: allow only non-breaking updates and Desktop Manager changes |
|✔️ | Oct, 30 | `master` | (Day before ZHF) merge `staging-next` into `master`, prep for ZHF |
|✔️ | Nov, 1 | `master` | Begin ZHF, Focus on minimizing regressions in PRs targeting `master` |
|✔️ | Nov, 6 | `master` | Merge first `staging-next` fixes into master; begin second `staging-next` cycle |
|✔️ | Nov, 8 | `staging` | Unrestrict all breaking changes; new changes will not be present in `master` before branch-off |
|✔️ | Nov, 12 | `master` | Merge second `staging-next` fix cycle |
|✔️ | Nov, 13 | `staging-next` | Unrestrict all breaking changes; new changes will not be present in `master` before branch-off |
|✔️ | Nov, 14 | `master`, `release-24.11` | Perform Branch-off, create release channels, create new beta / unstable tags |
|✔️ | Nov, 15 | `master`, `release-24.11` | ZHF transitions to "backporting" workflow |
|✔️ | Nov, 16 | `release-24.11` | Prepare for release, finish remaining issues |
|✔️ | Nov, 30 | `release-24.11` | Release! Also, ZHF ends |
|✔️ | Dec, 7 | - | Release Retrospective Meeting |

*Note*: Dates reflected are in [AoE (Anywhere on Earth) time](https://www.timeanddate.com/time/zones/aoe).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339153
