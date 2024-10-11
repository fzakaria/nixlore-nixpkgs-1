From: "janWilejan" <janWilejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update request: all firefox forks (CVE-2024-9680)
Date: Fri, 11 Oct 2024 17:39:25 +0000
Message-ID: <347960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347960
X-GitHub-Login: janWilejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name:
  * librewolf 130.0-3 → 131.0.2-1
  * mullvad-browser 13.5.6 →13.5.7
  * floorp 11.19.0 → 11.19.1
  * tor-browser: 13.5.6 → 13.5.7
- Latest released version: 131.0.2-1, 13.5.7, 11.19.1, 13.5.7
- Current version on the unstable channel: 130.0-3, 13.5.6, 11.19.0, 13.5.6
- Current version on the stable/release channel: 130.0-3, 13.5.6, 11.19.0, 13.5.6

- [*] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)
  * PRs for all affected firefox forks have *already been made*, but *only firefox{,-bin,-esr}* has been merged into stable nixos-24.05.
  * https://github.com/NixOS/nixpkgs/pull/347594
  * https://github.com/NixOS/nixpkgs/pull/347613
  * https://github.com/NixOS/nixpkgs/pull/347677
  * https://github.com/NixOS/nixpkgs/pull/347593

This critical 0-day vulnerability affects *all* forks of firefox and they *all* need to be backported to stable nixos.
PRs for tor-browser, mullvad-browser, and librewolf were opened 2 days ago and still aren't available on nixos-24.05 or unstable. Why aren't they available yet?

https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=floorp+librewolf+mullvad-browser

**Notify maintainers**

@felschr @panicgh @dotlambda @christoph-heiss @mweinelt

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347960
