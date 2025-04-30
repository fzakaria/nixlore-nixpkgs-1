From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.qrcode: 8.0 -> 8.2
Date: Wed, 30 Apr 2025 19:42:13 +0000
Message-ID: <403126.c2843094322@nixpkgs.nixlore.dev>
In-Reply-To: <403126@nixpkgs.nixlore.dev>
References: <403126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403126#issuecomment-2843094322
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 403126`

---
### `aarch64-darwin`

  :fast_forward: 16 packages marked as broken and skipped:

- baserow
- baserow.dist
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- gigalixir
- gigalixir.dist
- glitchtip
- netbox_3_7
- open-webui
- open-webui.dist
- paperless-ngx
- paperless-ngx.dist
- python312Packages.froide
- python312Packages.froide.dist

  :x: 10 packages failed to build:

- blocksat-cli (python312Packages.blocksat-cli)
- blocksat-cli.dist (python312Packages.blocksat-cli.dist)
- electron-cash
- electron-cash.dist
- electrum
- electrum.dist
- python313Packages.blocksat-cli
- python313Packages.blocksat-cli.dist
- sourcehut.metasrht
- sourcehut.metasrht.dist

  :white_check_mark: 127 packages built:

- arubaotp-seed-extractor
- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist
- fdroidserver
- fdroidserver.dist
- lyto
- lyto.dist
- magic-wormhole (python312Packages.magic-wormhole)
- magic-wormhole.dist (python312Packages.magic-wormhole.dist)
- maigret
- maigret.dist
- netbox (netbox_4_2)
- netbox_4_1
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
- python312Packages.bilibili-api-python
- python312Packages.bilibili-api-python.dist
- python312Packages.borb
- python312Packages.borb.dist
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
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-floorplan-plugin
- python312Packages.netbox-floorplan-plugin.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.pyhanko
- python312Packages.pyhanko.dist
- python312Packages.python-escpos
- python312Packages.python-escpos.dist
- python312Packages.qrcode
- python312Packages.qrcode-terminal
- python312Packages.qrcode-terminal.dist
- python312Packages.qrcode.dist
- python312Packages.reportlab-qrcode
- python312Packages.reportlab-qrcode.dist
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python313Packages.bilibili-api-python
- python313Packages.bilibili-api-python.dist
- python313Packages.borb
- python313Packages.borb.dist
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
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.pyhanko
- python313Packages.pyhanko.dist
- python313Packages.python-escpos
- python313Packages.python-escpos.dist
- python313Packages.qrcode
- python313Packages.qrcode-terminal
- python313Packages.qrcode-terminal.dist
- python313Packages.qrcode.dist
- python313Packages.reportlab-qrcode
- python313Packages.reportlab-qrcode.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- social-engineer-toolkit
- tandoor-recipes
