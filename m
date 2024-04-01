From: "PastMoments" <PastMoments@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: pipewire-module-xrdp
Date: Mon, 01 Apr 2024 10:00:59 +0000
Message-ID: <300653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300653
X-GitHub-Login: PastMoments
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
An xrdp module enabling PipeWire source and sink, such that audio playback and input with Pipewire should work over RDP with the existing NixOS xrdp service.

A similar package for Pulseaudio (pulseaudio-module-xrdp) was requested and implemented recently, as such currently the existing NixOS xrdp service only supports Pulseaudio.
https://github.com/NixOS/nixpkgs/issues/147730

Implementing this would allow for audio over xrdp to work for more environments (or at least simplify the configs), as i believe gnome currently requires pipewire be enabled?

**Metadata**

* homepage URL: https://github.com/neutrinolabs/pipewire-module-xrdp/
* source URL: https://github.com/neutrinolabs/pipewire-module-xrdp/
* license: mit
* platforms: linux

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300653
