From: "fernsehmuell" <fernsehmuell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jibri in nixos 23.11 is broken
Date: Tue, 09 Jan 2024 12:04:51 +0000
Message-ID: <279811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279811
X-GitHub-Login: fernsehmuell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If you want to record in jitsi using jibri, you get a ffmpeg error described here:
https://github.com/jitsi/jibri/issues/521 and fixed here: https://github.com/jitsi/jibri/pull/522

### Steps To Reproduce
Steps to reproduce the behavior:
1. setup jibri in jitsi-meet
2. start a recording
3. after a few seconds the recording stops.

### Expected behavior
It should tell you that the recording started. And only stop, if you press the stop button.

The easiest fix would be to upgrade the version to 8.0-160-g5af7dd7 (like in unstable)
Or patch the [xorg-video-dummy.conf](https://github.com/jitsi/jibri/pull/522/files#diff-0ac8721d266f43634213ca1b1995f895c0d892ca413b28164853790a60d1e2de) file.

### Notify maintainers
@cleeyv
@ryantm
@yuka

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279811
