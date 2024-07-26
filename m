From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jitsi Breakout rooms missing
Date: Fri, 26 Jul 2024 13:22:51 +0000
Message-ID: <330169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330169
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After a recent jitsi update the breakout room behaviour seems to be gone

### Steps To Reproduce
Steps to reproduce the behavior:
1. enable jitsi
2. set `services.jitsi-meet.config.breakoutRooms.hideAddRoomButton = false;` which is also the default so shouldn't matter
3. see not breakout rooms in jitsi room

### Expected behavior
have a breakout room button as a moderator (or everyone, that would be even nicer)

### Additional context
full config can be found here: https://github.com/Lassulus/superconfig/blob/master/2configs/services/coms/jitsi.nix
### Notify maintainers

@cleeyv
@ryantm
@Lassulus
@yayayayaka 
@asymmetric 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12, NixOS, 24.11 (Vicuna), 24.11.20240721.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.3`
 - nixpkgs: `/nix/store/phriw1by45ch7av1jzb1c3xs46jkpd05-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330169
