From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Tracking Issue] systemd v255
Date: Sun, 19 Nov 2023 15:30:21 +0000
Message-ID: <268521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268521
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a tracking issue to bring systemd v255 in NixOS.

### Issues

- [x] Prefix workarounds: https://gist.github.com/ElvishJerricco/60f223e34cdd5916250029217777def6 all over nixpkgs.
  This was fixed upstream by https://github.com/systemd/systemd/pull/30115  

### Discovered bugs

None so far.

### Features to deal with

- [ ] `soft-reboot` has to be disabled until it's proven to work well

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268521
