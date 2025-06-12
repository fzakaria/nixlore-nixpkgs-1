From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTests.sway: nagbar test failure on aarch64-linux
Date: Thu, 12 Jun 2025 18:53:54 +0000
Message-ID: <416217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416217
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://hydra.nixos.org/build/299929144#tabs-buildsteps

---

The failing test is the nagbar test.

It measures the screen height before activating it (777px) and after activating it (744px). It expects the height so shrink, but for some reason it does not on aarch64-linux.

I can see the `swaynag` in `ps`, but it is not visible on a screenshot.

aarch64-liinux
![nagbar](https://github.com/user-attachments/assets/9b8a15c3-7b0e-460d-87d7-f64af378fef9)


x86_64-linux
![sway_exit](https://github.com/user-attachments/assets/4bd51228-bf37-44f1-8ce1-06434637b257)

_Originally posted by @mweinelt in https://github.com/NixOS/nixpkgs/issues/415154#issuecomment-2967802715_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/416217
