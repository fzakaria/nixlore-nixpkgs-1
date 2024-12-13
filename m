From: "yeus" <yeus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: signal desktop missing emojis...
Date: Fri, 13 Dec 2024 18:53:20 +0000
Message-ID: <364993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364993
X-GitHub-Login: yeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When using signal desktop  (package:    signal-desktop). Almost all emojis are missing.  

## Steps To Reproduce

Steps to reproduce the behavior:

1. install nix (I am install it through home-manager standalone, I used the version from unstable branch and when I open signal desktop it tells me "Signal Desktop 7.34.0 ⁨production⁩"). SO I think everything is in the "newest" version...
2. make sure, you start fresh (delete ~/.config/Signal)
3. write any messages

## Expected behavior

Should display the emojis

## Screenshots

![image](https://github.com/user-attachments/assets/9fde20a4-d95c-4216-8d72-d58d4840580e)

Its interesting, that emojis still get displayed though:

![image](https://github.com/user-attachments/assets/86294a14-4555-46d8-8251-ca05c0730e88)

In this image, all the correct emojis are present, the missing emoji icon still appears for every one of them. 

## Additional context

There are these similar issued on signal, but they're marked as resolved?

https://github.com/signalapp/Signal-Desktop/issues/293

I tried resetting signal by deleting the ~/.config/Signal folder,   but no difference. The problem persists even after a reset...

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.05 (Uakari), 24.05.20241127.0c5b4ec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/jld2gamlrnnfbs4z9cnz2yax9smas0g8-source`

## Notify maintainers

@Mic92 @equirosa @urandom2 @emilazy 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364993
