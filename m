From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] autopsy: init at 4.21.0
Date: Thu, 18 Apr 2024 19:43:40 +0000
Message-ID: <305130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305130
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR adds [autopsy](https://github.com/sleuthkit/autopsy), a digital forensics platform and graphical interface to [The Sleuth Kit](https://github.com/sleuthkit/sleuthkit) and other digital forensics tools. It can be used to investigate what happened on a computer. You can even use it to recover photos from your camera's memory card.

fixes: #173227
related to: #81418

This package was originally based on the autopsy package from [nix-security](https://github.com/juliosueiras-nix/nix-security). That one builds openjfx and sleuthkit from scratch, they were not in nixpkgs at the time. However, the latest version of autopsy is compatible with sleuthkit and openjfx from nixpkgs.

This package is built from the github release of autopsy. Autopsy contains a lot of vendored java dependencies, getting rid of them seems unfeasible.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested with [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/305130
base-commit: f1efdfc2c8e737e3bbf3083390de6d74b2ed7812
