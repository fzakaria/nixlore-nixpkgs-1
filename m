From: "betalars" <betalars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome collides with pipewire
Date: Thu, 06 Jun 2024 13:38:38 +0000
Message-ID: <317754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317754
X-GitHub-Login: betalars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When setting [services.xserver.desktopManager.gnome.enable](https://search.nixos.org/options?channel=unstable&show=services.xserver.desktopManager.gnome.enable&from=0&size=50&sort=relevance&type=packages&query=gnome) to true, I get an error stating "Using PipeWire as the sound server conflicts with PulseAudio. This option requires `hardware.pulseaudio.enable` to be set to false"

This is despite gnome supporting pipewire.

### Additional context
[my configuration](https://gitlab.com/betalars/hier-gibt-es-nix-zu-sehen)

### Ideas to resolve
I do not know if this is a nix architecture fail. Something something nix options cannot know if other options are set and plasma needs some sort of audio server.

If this is the case, I would recommend implementing a better error message at least.

But I then don't understand, why this would work on plasma. Maybe you can look into their package and find out how they resolved it.

### Notify maintainers

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.11 (Vicuña), 24.11.20240531.57610d2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/5jgh89kgmrb687c254wxdac4cj5hqjw8-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317754
