From: "ShalokShalom" <ShalokShalom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Configuration options for systemd-homed
Date: Wed, 03 Apr 2024 19:51:07 +0000
Message-ID: <301337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301337
X-GitHub-Login: ShalokShalom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We merged support for [systemd-homed](https://systemd.io/HOME_DIRECTORY/) in [March 2023.](https://github.com/NixOS/nixpkgs/pull/205121)

You can find more information about that [here in the Arch Wiki.](https://wiki.archlinux.org/title/Systemd-homed)

You can also watch this [talk](https://www.youtube.com/watch?v=ZYOHvzv2T64) of Lennart Poettering.

This issue exists in order to track the progress on the configuration support for it.

I suggest the following order (this might be naive, so feel free to point that out 😉)

- [ ] Considering which options do make sense
- [ ] Implement said options

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301337
