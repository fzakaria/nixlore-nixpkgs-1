From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: drop deprecated Yubico packages
Date: Sat, 07 Jun 2025 05:34:18 +0000
Message-ID: <414651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414651
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages have been archived by upstream.

- [ ] [libykclient](https://search.nixos.org/packages?channel=unstable&show=libykclient&from=0&size=50&sort=relevance&type=packages&query=libykclient) https://github.com/NixOS/nixpkgs/pull/469246
- [ ] [libyubikey](https://search.nixos.org/packages?channel=unstable&show=libyubikey&from=0&size=50&sort=relevance&type=packages&query=yubico) https://github.com/pwsafe/pwsafe/issues/1515
- [ ] [python3Packages.yubico](https://search.nixos.org/packages?channel=unstable&show=python313Packages.yubico&from=0&size=50&sort=relevance&type=packages&query=yubico) https://gitlab.gnome.org/World/secrets/-/issues/633
- [ ] [yubico-pam](https://search.nixos.org/packages?channel=unstable&show=yubico-pam&from=0&size=50&sort=relevance&type=packages&query=yubico) (with module) (yubikey-personalization depend on this?) https://github.com/NixOS/nixpkgs/pull/469246
- [x] [yubikey-manager-qt](https://search.nixos.org/packages?channel=unstable&show=yubikey-manager-qt&from=0&size=50&sort=relevance&type=packages&query=yubikey-manager) https://github.com/NixOS/nixpkgs/pull/414645
- [ ] [yubikey-personalization](https://search.nixos.org/packages?channel=unstable&show=yubikey-personalization&from=0&size=50&sort=relevance&type=packages&query=yubikey-) https://github.com/pwsafe/pwsafe/issues/1515
- [x] [yubikey-personalization-gui](https://search.nixos.org/packages?channel=unstable&show=yubikey-personalization-gui&from=0&size=50&sort=relevance&type=packages&query=yubikey-) https://github.com/NixOS/nixpkgs/pull/414645

These are not dropped and can be used as alternative:

[yubioath-flutter](https://search.nixos.org/packages?channel=unstable&show=yubioath-flutter&from=0&size=50&sort=relevance&type=packages&query=yubioath)
[yubikey-manager](https://search.nixos.org/packages?channel=unstable&show=yubikey-manager&from=0&size=50&sort=relevance&type=packages&query=yubikey-manager)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/414651
