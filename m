From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ffmpeg_4-full
Date: Tue, 16 Jan 2024 23:06:54 +0000
Message-ID: <281415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281415
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `ffmpeg_4-full` on master

### Build log

[ERROR: libvmaf >= 1.5.2 not found using pkg-config](https://gist.github.com/gepbird/2011e3ed12ee32d4acf93278db2c77f9)

### Additional context

Started bisecting the bad commit, but gave up after long build times and other errors. Bad commit is between [e84ea88..fd3dc16](https://github.com/NixOS/nixpkgs/compare/e84ea880db4b2a7a55227125bfce3db81002f08a..fd3dc169bbcda1a05a9c5ddaba20dc2984786716).

### Notify maintainers

@Atemu @arthsmn

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.4-zen1, NixOS, 24.05 (Uakari), 24.05.20231211.a9bf124`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281415
