From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: tuned
Date: Mon, 22 Apr 2024 06:08:41 +0000
Message-ID: <305919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305919
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

TuneD is a system tuning service for Linux. It:

* monitors connected devices using the udev device manager
* tunes system settings according to a selected profile
* supports various types of configuration like sysctl, sysfs, or kernel boot command line
* parameters, which are integrated in a plug-in architecture
* supports hot plugging of devices and can be controlled from the command line or through D-Bus, so
* it can be easily integrated into existing administering solutions: for example, with Cockpit
* can be run in no-daemon mode with limited functionality (for example, no support for D-Bus, udev,
* tuning of newly created processes, and so on) for systems with reduced resources
* stores all its configuration cleanly in one place – in the TuneD profile – instead of having
* configuration on multiple places and in custom scripts

**Metadata**

* homepage URL: https://tuned-project.org/
* source URL: https://github.com/redhat-performance/tuned
* license: gpl2
* platforms: linux

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305919
