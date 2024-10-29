From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_zfs=5Funstable_2.2.6_=E2=86=92_zfs-2.3-release_?= =?utf-8?q?/_zfs-2.3.0-rc2?=
Date: Tue, 29 Oct 2024 08:26:11 +0000
Message-ID: <352054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352054
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: zfs_unstable
- Latest released version: zfs-2.3-release (branch) / zfs-2.3.0-rc2 (tag)

- Current version on the unstable channel: 2.2.6
- Current version on the stable/release channel: 2.2.6

- [ ] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers** @adamcstephens @amarshall

-----

Note for maintainers: Please tag this issue in your PR.

Y’all saw me hope that a minor version bump would *just work™*, but the amount of changes went beyond what I knew about the project as well as had the energy to try to figure out in Nixpkgs pull #348703 <https://github.com/NixOS/nixpkgs/pull/348703>. However, as has been the case many times over, without keeping unstable following the staging branch, eventually/inevitably the kernels get deprecated like in the “linux_6_10: remove, eol” commit `9b08aa08ad7c6e32d22ab48f5968cebef1742892` <https://github.com/NixOS/nixpkgs/commit/9b08aa08ad7c6e32d22ab48f5968cebef1742892>. I can’t be in a stable state on the LTS kernel due to hardware. I am familiar enough with Nix now that I believe I can keep around a 6.10 overlay, but for others, especially with backups or not-too-important data, will find swapping to `zfs_unstable` to be the easier temporary solution. With the new direct IO support, I would love to try 2.3.x, but currently we are not up-to-date as the `*-unstable` branch should be trying its best to track latest staging. This probably won’t be the easiest job, but the 2.3.x release is on the horizon for stable anyhow.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

[^1]

[^1]: Please consider [giving up MS GitHub](https://sfconservancy.org/GiveUpGitHub/) or offering a non-proprietary, non-US-corporate-controlled mirror for this free software project. I wish to delete this Microsoft account in the future, but I need more projects like this to support alternative methods to send patches & contribute.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352054
