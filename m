From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mopidy: gst-plugin-scan[2916]: pygobject initialization failed: could not import gobject (error was: ModuleNotFoundError("No module named 'gi'"))
Date: Thu, 21 Nov 2024 12:20:37 +0000
Message-ID: <357881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357881
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I get this error when running a cross-compiled version of Mopidy.
```
gst-plugin-scan[2916]: pygobject initialization failed: could not import gobject (error was: ModuleNotFoundError("No module named 'gi'"))
```
It isn't fatal and doesn't appear to impact the ability for Mopidy to playback audio.

Now that I check, you can just as easily reproduce the error using `nix run`.

## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix run nixpkgs#mopidy`

## Expected behavior

No error message.

## Screenshots

## Additional context

This occurs after updating my [Piceiver](https://github.com/jwillikers/piceiver) project to NixOS 24.11.
The Iris and Jellyfin plugins are included.

## Metadata
```
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.54-rt44, NixOS, 24.11 (Vicuna), 24.11.20241116.057f63b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/idq1bmwwy9rlkc21hccvx42wlwpxsx1f-source`
```
## Notify maintainers

@fpletz

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357881
