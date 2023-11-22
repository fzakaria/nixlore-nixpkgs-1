From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package... Misconfiguration? usb-modeswitch-data
Date: Wed, 22 Nov 2023 04:51:41 +0000
Message-ID: <269113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269113
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When installing `usb-modeswitch-data` one would expect it to install the files as appropriate; specifically such that `udev` finds rules and is able to act on them. (Please rename the issue to somthing better, I couldn't think of anything)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `usb-modeswitch` and `usb-modeswitch-data`
2. Connect a device that needs them to work
3. It doesn't work

### Expected behavior
udev should detect the device being detected, and automatically run `usb-modeswitch` with the correct parameters to switch the device to the correct mode.

So far as I can tell, this does not happen - `/etc/usb-modeswitch.d` is not populated and the rules for udev are not installed.

### Notify maintainers

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269113
