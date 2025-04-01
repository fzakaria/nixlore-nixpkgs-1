From: "WesleyAC" <WesleyAC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Brother MFC-J4335DW driver
Date: Tue, 01 Apr 2025 01:46:18 +0000
Message-ID: <395055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395055
X-GitHub-Login: WesleyAC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the package

Driver for the Brother MFC-J4335DW printer.

### Upstream homepage

https://www.brother-usa.com/products/mfcj4335dw

### Source URL

https://support.brother.com/g/b/downloadtop.aspx?c=us&lang=en&prod=mfcj4335dw_us_eu

### License

GPL v2

### Platforms

x86_64-linux

### Additional context

I tried modifying a existing package for this, but the cupswrapper package seems to rely on the source code, which I couldn't figure out where to download (this is probably a GPL violation on Brother's part, but alas). If someone who has done this process before could point me to where that might be, a effective way to get Brother to provide it, or how to proceed with just the deb/rpm, that would be great.

CC @yochai @6543 @ramkromberg who maintain drivers for similar brother models.

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28new%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%220.kind%3A+packaging+request%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### For this package's maintainers:


Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/395055
