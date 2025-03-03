From: "alper-han" <alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: video-subtitle-extractor
Date: Mon, 03 Mar 2025 21:45:48 +0000
Message-ID: <386844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386844
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the package

This program scans the image in a video as “hardcoded subtitle” and tries to create a subtitle file like the image.
Working logic: It scans the set area on the screen, detects subtitles and creates a subtitle file accordingly.

### Upstream homepage

https://github.com/YaoFANGUK/video-subtitle-extractor/

### Source URL

https://github.com/YaoFANGUK/video-subtitle-extractor/releases/download/1.0.0/cudnn-linux-x86_64-8.4.1.50_cuda11.6-archive.tar.xz

### License

Apache-2.0 license

### Platforms

aarch64-darwin, x86_64-linux, aarch64-linux, x86_64-darwin

### Additional context

https://github.com/YaoFANGUK/video-subtitle-extractor/blob/main/README_en.md
https://github.com/eritpchy/video-subtitle-extractor/releases
https://github.com/eritpchy/videosubfinder-cli

It looks like it might get a new update soon.
You have to decide which repo to use.

This package is very useful for those who can't find subtitles.
In this way, subtitle files can be obtained from videos.
It will be useful to add subtitles to the image with better quality.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/386844
