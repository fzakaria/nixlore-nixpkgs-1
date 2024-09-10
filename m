From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: androidndk should not depend on OpenJDK
Date: Tue, 10 Sep 2024 21:45:25 +0000
Message-ID: <341104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341104
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

452854a13cd7f3a4f687096423652040da56e289 mentions that it's required: "We just need jdk for this script that helps set up toolchains."

### Describe the bug
I don't think OpenJDK is required.
[The AUR's android-ndk package doesn't depend on it](https://aur.archlinux.org/packages/android-ndk)
If it is required, could you Ericson2314 mention the script, and add a comment about it to the source?

<https://android.googlesource.com/platform/ndk/+/refs/heads/main/build> doesn't have any references to Java

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build ndk-bundle (e.g. as a dependency of `pkgsCross.aarch64-android-prebuilt.stdenv.cc`)
2. OpenJDK gets pulled

### Expected behavior
androidndk should not depend on OpenJDK

### Notify maintainers

@Ericson2314 You authored the blamed commit

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341104
