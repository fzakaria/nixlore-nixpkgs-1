From: "itsethandev" <itsethandev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: JoyShockMapper
Date: Mon, 03 Feb 2025 00:58:15 +0000
Message-ID: <378981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378981
X-GitHub-Login: itsethandev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the package

JoyShockMapper is a program that enables the configuration of many gamepads with a specific emphasis on gyro aiming and the flick stick.

### Upstream homepage

_No response_

### Source URL

https://github.com/Electronicks/JoyShockMapper

### License

MIT

### Platforms

x86_64-linux

### Additional context

I have been attempting for quite a while to get this to work via a flake, but have repeatedly come up against a wall because the source code CMake involves fetchcontent calls, and I am not as familiar with how to work around these. I have made some progress, but nothing successful yet. Here is my flake up to this point if it would be helpful to anyone. I've attached it as a .txt even though this would normally be a flake.nix, but github is restricting the .nix filetype.

[flake.txt](https://github.com/user-attachments/files/18634942/flake.txt)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/378981
