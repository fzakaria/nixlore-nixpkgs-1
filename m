From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreoffice: still 7.6 -> 24.2, fresh 24.2 -> 24.8, more cleanups, more system deps
Date: Fri, 23 Aug 2024 20:00:35 +0000
Message-ID: <336839.c2307732216@nixpkgs.nixlore.dev>
In-Reply-To: <336839@nixpkgs.nixlore.dev>
References: <336839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336839#issuecomment-2307732216
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 336839` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python311Packages.sunpy
- python311Packages.sunpy.dist

  5 packages failed to build:

- odoo
- odoo.dist
- odoo16
- odoo16.dist
- powerdns-admin

  140 packages built:

- apacheHttpdPackages.mod_auth_mellon
- aqbanking
- authentik
- certbot-full
- frigate
- gnucash
- home-assistant-component-tests.onvif
- home-assistant-component-tests.totalconnect
- jasp-desktop
- kmymoney
- lasso
- lexicon (python312Packages.dns-lexicon)
- lexicon.dist (python312Packages.dns-lexicon.dist)
- libreoffice (libreoffice-still)
- libreoffice-collabora
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt (libreoffice-qt-still)
- libreoffice-qt-fresh
- libreoffice-qt-fresh-unwrapped
- libreoffice-qt-still-unwrapped
- libreoffice-qt6 (libreoffice-qt6-still)
- libreoffice-qt6-fresh
- libreoffice-qt6-fresh-unwrapped
- libreoffice-qt6-unwrapped
- libreoffice-still-unwrapped
- mailman-web
- mailman-web.dist
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam.dist
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse-unwrapped
- matrix-synapse-unwrapped.dist
- netbox (netbox_3_7)
- open-vm-tools
- open-vm-tools-headless
- open-vm-tools-headless.dev
- open-vm-tools.dev
- openscap
- paperless-ngx
- paperwork
- paperwork.dist
- peering-manager
- pretix
- pretix.dist
- python311Packages.certbot-dns-ovh
- python311Packages.certbot-dns-ovh.dist
- python311Packages.dj-rest-auth
- python311Packages.dj-rest-auth.dist
- python311Packages.django-allauth
- python311Packages.django-allauth-2fa
- python311Packages.django-allauth-2fa.dist
- python311Packages.django-allauth.dist
- python311Packages.django-mailman3
- python311Packages.django-mailman3.dist
- python311Packages.dns-lexicon
- python311Packages.dns-lexicon.dist
- python311Packages.drf-spectacular
- python311Packages.drf-spectacular.dist
- python311Packages.netbox-reorder-rack
- python311Packages.netbox-reorder-rack.dist
- python311Packages.onvif-zeep
- python311Packages.onvif-zeep-async
- python311Packages.onvif-zeep-async.dist
- python311Packages.onvif-zeep.dist
- python311Packages.paperwork-backend
- python311Packages.paperwork-backend.dist
- python311Packages.paperwork-shell
- python311Packages.paperwork-shell.dist
- python311Packages.pysaml2
- python311Packages.pysaml2.dist
- python311Packages.python3-saml
- python311Packages.python3-saml.dist
- python311Packages.simple-salesforce
- python311Packages.simple-salesforce.dist
- python311Packages.social-auth-app-django
- python311Packages.social-auth-app-django.dist
- python311Packages.social-auth-core
- python311Packages.social-auth-core.dist
- python311Packages.softlayer
- python311Packages.softlayer.dist
- python311Packages.total-connect-client
- python311Packages.total-connect-client.dist
- python311Packages.xmlsec
- python311Packages.xmlsec.dist
- python311Packages.zeep
- python311Packages.zeep.dist
- python312Packages.certbot-dns-ovh
- python312Packages.certbot-dns-ovh.dist
- python312Packages.dj-rest-auth
- python312Packages.dj-rest-auth.dist
- python312Packages.django-allauth
- python312Packages.django-allauth-2fa
- python312Packages.django-allauth-2fa.dist
- python312Packages.django-allauth.dist
- python312Packages.django-mailman3
- python312Packages.django-mailman3.dist
- python312Packages.drf-spectacular
- python312Packages.drf-spectacular.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.onvif-zeep
- python312Packages.onvif-zeep-async
- python312Packages.onvif-zeep-async.dist
- python312Packages.onvif-zeep.dist
- python312Packages.paperwork-backend
- python312Packages.paperwork-backend.dist
- python312Packages.paperwork-shell
- python312Packages.paperwork-shell.dist
- python312Packages.pysaml2
- python312Packages.pysaml2.dist
- python312Packages.python3-saml
- python312Packages.python3-saml.dist
- python312Packages.simple-salesforce
- python312Packages.simple-salesforce.dist
- python312Packages.social-auth-app-django
- python312Packages.social-auth-app-django.dist
- python312Packages.social-auth-core
- python312Packages.social-auth-core.dist
- python312Packages.softlayer
- python312Packages.softlayer.dist
- python312Packages.total-connect-client
- python312Packages.total-connect-client.dist
- python312Packages.xmlsec
- python312Packages.xmlsec.dist
- python312Packages.zeep
- python312Packages.zeep.dist
- tandoor-recipes
- unoconv
- weblate
- weblate.dist
- weblate.static
- xmlsec
- xmlsec.dev
