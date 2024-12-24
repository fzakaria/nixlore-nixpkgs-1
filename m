From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud30Packages.app.contacts: version and sha256 do not match the tarball
Date: Tue, 24 Dec 2024 11:47:31 +0000
Message-ID: <367892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367892
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
git checkout nixos-24.11
nix build .#nextcloud30Packages.apps.contacts
error: hash mismatch in fixed-output derivation '/nix/store/qr0kzgrhwy7dmnc5jwa9bzilndj0imki-contacts-v6.1.2.tar.gz.drv':
        likely URL: https://github.com/nextcloud-releases/contacts/releases/download/v6.1.2/contacts-v6.1.2.tar.gz
         specified: sha256-M3AC9KT3aMpDYeGgfqVWdI4Lngg/yw/36HSBS3N+G5c=
            got:    sha256-Slk10WZfUQGsYnruBR5APSiuBd3jh3WG1GIqKhTUdfU=
error: 1 dependencies of derivation '/nix/store/yznxxnzyjhq6h9inhlfjr1a7s5fzmcml-nextcloud-app-contacts-6.1.1.drv' failed to build
```

## Notify maintainers
@britter

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367892
