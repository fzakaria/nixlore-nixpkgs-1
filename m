From: "leguteape" <leguteape@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Request: wuimg
Date: Sat, 10 May 2025 16:26:36 +0000
Message-ID: <405934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405934
X-GitHub-Login: leguteape
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Package name

wuimg

### Upstream version

Commit: ccfb85ded2 (No releases or tags)

### Additional context

#### wuimg (Frugal image viewer)

wu is a minimalistic but not barebones image viewer. It aims for comfort,
speed, accurate color rendering, and format documentation/preservation.

wu is meant as a terminal companion, so launching from one is recommended.


##### Features

* Few keybindings
* No graphical elements besides the image; all status text goes to stdout
* Displays EXIF, XMP, and format-specific metadata
* Support for embedded ICC profiles and format-specific colorspaces
  * At the moment, images are converted to sRGB for display
* Can browse archives, via libarchive
* Doesn't modify the original file when rotating!
* Runs on Wayland, DRM/KMS, and X11


##### Supported formats

More than 108 formats are supported, ranging from the common to the niche.

**Repo**: https://codeberg.org/kaleido/wuimg

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/405934
