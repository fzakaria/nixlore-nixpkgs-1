From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pypng: ref -> tag, update homepage, 0.20220715.0 -> 0.20231004.0
Date: Wed, 23 Apr 2025 23:44:56 +0000
Message-ID: <399313.c2825782857@nixpkgs.nixlore.dev>
In-Reply-To: <399313@nixpkgs.nixlore.dev>
References: <399313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399313#issuecomment-2825782857
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 399313 --skip-package-regex python31(2|3)Packages\.netbox --skip-package-regex netbox`

---
### `aarch64-darwin`

  :fast_forward: 15 packages marked as broken and skipped:

- baserow
- baserow.dist
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- gigalixir
- gigalixir.dist
- glitchtip
- open-webui
- open-webui.dist
- paperless-ngx
- paperless-ngx.dist
- python312Packages.froide
- python312Packages.froide.dist

  :x: 9 packages failed to build:

- ark-pixel-font
- blocksat-cli (python312Packages.blocksat-cli)
- blocksat-cli.dist (python312Packages.blocksat-cli.dist)
- electron-cash
- electron-cash.dist
- python313Packages.blocksat-cli
- python313Packages.blocksat-cli.dist
- sourcehut.metasrht
- sourcehut.metasrht.dist

  :white_check_mark: 150 packages built:

- arubaotp-seed-extractor
- electrum
- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist
- electrum.dist
- fdroidserver
- fdroidserver.dist
- healthchecks
- lyto
- lyto.dist
- magic-wormhole (python312Packages.magic-wormhole)
- magic-wormhole.dist (python312Packages.magic-wormhole.dist)
- maigret
- maigret.dist
- onionshare
- onionshare.dist
- pacu
- pacu.dist
- paperless-asn-qr-codes
- paperless-asn-qr-codes.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- posteid-seed-extractor
- powerdns-admin
- python312Packages.accupy
- python312Packages.accupy.dist
- python312Packages.aiounifi
- python312Packages.aiounifi.dist
- python312Packages.bilibili-api-python
- python312Packages.bilibili-api-python.dist
- python312Packages.borb
- python312Packages.borb.dist
- python312Packages.cypherpunkpay
- python312Packages.cypherpunkpay.dist
- python312Packages.devolo-plc-api
- python312Packages.devolo-plc-api.dist
- python312Packages.dj-rest-auth
- python312Packages.dj-rest-auth.dist
- python312Packages.django-allauth
- python312Packages.django-allauth.dist
- python312Packages.django-mfa3
- python312Packages.django-mfa3.dist
- python312Packages.django-otp
- python312Packages.django-otp-webauthn
- python312Packages.django-otp-webauthn.dist
- python312Packages.django-otp.dist
- python312Packages.django-two-factor-auth
- python312Packages.django-two-factor-auth.dist
- python312Packages.drf-spectacular
- python312Packages.drf-spectacular.dist
- python312Packages.drf-standardized-errors
- python312Packages.drf-standardized-errors.dist
- python312Packages.flask-security
- python312Packages.flask-security.dist
- python312Packages.flet
- python312Packages.flet.dist
- python312Packages.fpdf2
- python312Packages.fpdf2.dist
- python312Packages.matplotx
- python312Packages.matplotx.dist
- python312Packages.perfplot
- python312Packages.perfplot.dist
- python312Packages.pixel-font-builder
- python312Packages.pixel-font-builder.dist
- python312Packages.pixel-font-knife
- python312Packages.pixel-font-knife.dist
- python312Packages.pyhanko
- python312Packages.pyhanko.dist
- python312Packages.pypng
- python312Packages.pypng.dist
- python312Packages.python-escpos
- python312Packages.python-escpos.dist
- python312Packages.qrcode
- python312Packages.qrcode-terminal
- python312Packages.qrcode-terminal.dist
- python312Packages.qrcode.dist
- python312Packages.reportlab-qrcode
- python312Packages.reportlab-qrcode.dist
- python312Packages.segno
- python312Packages.segno.dist
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python313Packages.accupy
- python313Packages.accupy.dist
- python313Packages.aiounifi
- python313Packages.aiounifi.dist
- python313Packages.bilibili-api-python
- python313Packages.bilibili-api-python.dist
- python313Packages.borb
- python313Packages.borb.dist
- python313Packages.cypherpunkpay
- python313Packages.cypherpunkpay.dist
- python313Packages.devolo-plc-api
- python313Packages.devolo-plc-api.dist
- python313Packages.dj-rest-auth
- python313Packages.dj-rest-auth.dist
- python313Packages.django-allauth
- python313Packages.django-allauth.dist
- python313Packages.django-mfa3
- python313Packages.django-mfa3.dist
- python313Packages.django-otp
- python313Packages.django-otp-webauthn
- python313Packages.django-otp-webauthn.dist
- python313Packages.django-otp.dist
- python313Packages.django-two-factor-auth
- python313Packages.django-two-factor-auth.dist
- python313Packages.drf-spectacular
- python313Packages.drf-spectacular.dist
- python313Packages.drf-standardized-errors
- python313Packages.drf-standardized-errors.dist
- python313Packages.flet
- python313Packages.flet.dist
- python313Packages.fpdf2
- python313Packages.fpdf2.dist
- python313Packages.magic-wormhole
- python313Packages.magic-wormhole.dist
- python313Packages.matplotx
- python313Packages.matplotx.dist
- python313Packages.perfplot
- python313Packages.perfplot.dist
- python313Packages.pixel-font-builder
- python313Packages.pixel-font-builder.dist
- python313Packages.pixel-font-knife
- python313Packages.pixel-font-knife.dist
- python313Packages.pyhanko
- python313Packages.pyhanko.dist
- python313Packages.pypng
- python313Packages.pypng.dist
- python313Packages.python-escpos
- python313Packages.python-escpos.dist
- python313Packages.qrcode
- python313Packages.qrcode-terminal
- python313Packages.qrcode-terminal.dist
- python313Packages.qrcode.dist
- python313Packages.reportlab-qrcode
- python313Packages.reportlab-qrcode.dist
- python313Packages.segno
- python313Packages.segno.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- social-engineer-toolkit
- tandoor-recipes
- visidata
- visidata.dist
- vwsfriend
- vwsfriend.dist
