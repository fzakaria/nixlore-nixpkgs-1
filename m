From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mopidy: pipewire connection fails
Date: Fri, 26 Apr 2024 21:09:38 +0000
Message-ID: <307061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307061
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
Apr 26 16:39:27 nixos mopidy[405711]: [ALSOFT] (EE) Failed to connect PipeWire event context (errno: 112)
Apr 26 16:39:27 nixos mopidy[405711]: WARNING  2024-04-26 16:39:27,945 [405711:MainThread] mopidy.audio.gst
Apr 26 16:39:27 nixos mopidy[405711]:   GStreamer warning: Failed to connect: Connection refused
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. enable mopidy with `services.mopidy.enable = true;`
2. try to play any song in ncmpcpp
3. doesn't play

### Expected behavior
A clear and concise description of what you expected to happen.

mopidy would be able to connect to pipewire

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@fpletz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.6-zen1, NixOS, 24.05 (Uakari), 24.05.20240424.8a30b52`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/s6dwp581gngnw81h5qn52h2nqb70cvz9-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/307061
