From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Audio support for Dell XPS 13 (9320)
Date: Thu, 07 Mar 2024 12:56:39 +0000
Message-ID: <294048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294048
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I was very surprised to see that while the sound of a Dell XPS 13 (9320) works without any issue, the microphone records nothing (either volume is set to 0, or it records white noise… not sure why sometimes it is doing one or the other). I tried with 23.11, unstable, kernel 6.1, 6.6, 6.7 (latest_linux), pulseaudio, pipewire… can't find any setting that works. I tried to upgrade the firmwares, the BIOS, change settings in alsamixer… nothing. Note that some other people reported success on this computer, so not sure what is wrong.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install basic NixOs (say 23.11, commit 617579a78725, with pipewire… but I tried many other settings) and pavucontrol. I tried to use https://gist.github.com/notgne2/41ec4ce08982d42d803aac2dc485e27d?permalink_comment_id=4974254 to also get webcam (partially work, only firefox recognises it while cheeses does not… but it is a different question)
2. Open pavucontrol
3. Go to input devices : see that either no noise is reported, or white noise independent of the room noise.

### Additional context

See also my post here https://discourse.nixos.org/t/dell-xps-13-9320-microphone-not-working/40932/1 and https://discourse.nixos.org/t/blacklisted-module-does-not-work-goal-change-driver/40947 where I described other things I tried.

Seems like people also got some troubles back then https://github.com/NixOS/nixpkgs/issues/130882

https://gist.github.com/notgne2/41ec4ce08982d42d803aac2dc485e27d?permalink_comment_id=4974254

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294048
