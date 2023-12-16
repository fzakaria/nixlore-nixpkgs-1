From: "Herschenglime" <Herschenglime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_bitwig-studio_5.0.11_=E2=86=92_5.1?=
Date: Sat, 16 Dec 2023 08:01:50 +0000
Message-ID: <274657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274657
X-GitHub-Login: Herschenglime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: bitwig-studio
- Latest released version: 5.1

- Current version on the unstable channel: 5.0.11
- Current version on the stable/release channel: 5.0.11

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@bfortz
@michalrus
@mrVanDalo

# Important note about version change/upgrade plan
Since this is a 5.1 release, users of any of the 5.0 releases would need an active upgrade plan to actually be able to use this package ([source](https://www.bitwig.com/support/shop_license_activation/how-does-the-12-month-upgrade-plan-work-5/)).

I think the best course of action would be to make the `bitwig-studio` package point to the newer version (perhaps at `bitwig_studio5_1`?) and offer a separate `bitwig-studio5_0` package or something similar to users who don't have an active upgrade license but still have access to version 5. How would you normally handle this?

I tested locally and it works fine by just bumping the version and checksum. For now, I'm just using an overlay to get the newer package version, but I'd be happy to make the changes required to the package and do any version splitting pending maintainer guidance.

Thanks!

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274657
