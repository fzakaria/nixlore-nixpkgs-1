From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Tracking Issue] Sunset scripted initrd and scripted networking
Date: Thu, 08 Feb 2024 20:37:37 +0000
Message-ID: <287308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287308
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is about sunsetting our code for scripted initrd and scripted networking, including scripted initrd networking.

### Plan

- [ ] ~Switch the NixOS ISO to systemd initrd (#291750)~
- [ ] ~Generate new NixOS installs with systemd-networkd: https://github.com/NixOS/nixpkgs/pull/287105~
- [ ] ~Enable systemd initrd by default: Include fallbacks to automatically disable when unsupported features are used.~
- [ ] Warn about the usage of scripted initrd networking in 24.05
- [ ] Warn about the usage of scripted initrd in 24.05
- [ ] Warn about the usage of scripted networking in 24.11
- [ ] Warn about usage of `fileSystems.<name>.encrypted` in 24.05, for removal with scripted initrd
- [ ] Remove scripted initrd networking in 24.11
- [ ] Remove scripted initrd in 25.05
- [ ] Remove scripted networking in 25.11

### Requirements

- [ ] Documentation to replace systemd-networkd for various usecases
   - [ ] In initrd scenarios: unattended decryption

Involved in the operations: @ElvishJerricco (systemd stage / scripted initrd) @mweinelt (networkd) @RaitoBezarius (doing too many things as always…)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287308
