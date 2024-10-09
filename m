From: "kugland" <kugland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?The_mixer_doesn=E2=80=99t_open_on_MuseScore?=
Date: Wed, 09 Oct 2024 02:59:00 +0000
Message-ID: <347391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347391
X-GitHub-Login: kugland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It is not possible to open the mixer window in the latest version (4.4.2) of MuseScore in nixpkgs unstable. It seems to be some incompatibility with the Qt version.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open MuseScore.
2. Create a new score.
3. Try clicking on the button “Mixer.”

### Expected behavior
The Mixer should open normally.

### Notify maintainers

@doronbehar @vandenoever 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32-hardened1, NixOS, 24.05 (Uakari), 24.05.20241004.6e6b3dd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05"`
 - channels(user): `""`
 - nixpkgs: `/nix/store/ymskzig3is4dpkj43sa4q17vcsq0bf5b-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347391
