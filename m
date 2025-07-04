From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] froide-govplan: 0-unstable-2025-01-27 -> 0-unstable-2025-06-25
Date: Fri, 04 Jul 2025 19:18:57 +0000
Message-ID: <422026.c3037099991@nixpkgs.nixlore.dev>
In-Reply-To: <422026@nixpkgs.nixlore.dev>
References: <422026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422026#issuecomment-3037099991
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :fast_forward: 12 packages marked as broken and skipped:

- python312Packages.django-mailman3
- python312Packages.django-mailman3.dist
- python312Packages.dvc-gdrive
- python312Packages.dvc-gdrive.dist
- python312Packages.solo-python
- python312Packages.solo-python.dist
- python313Packages.django-mailman3
- python313Packages.django-mailman3.dist
- python313Packages.dvc-gdrive
- python313Packages.dvc-gdrive.dist
- python313Packages.solo-python
- python313Packages.solo-python.dist

  :fast_forward: 1 package blacklisted:

- nixos-install-tools

  :x: 21 packages failed to build:

- aws-adfs (python313Packages.aws-adfs)
- aws-adfs.dist (python313Packages.aws-adfs.dist)
- froide (python313Packages.froide)
- froide.dist (python313Packages.froide.dist)
- nitrokey-app2
- nitrokey-app2.dist
- nitrokey-fido2-firmware
- paperless-ngx
- paperless-ngx.dist
- pynitrokey (python313Packages.pynitrokey)
- pynitrokey.dist (python313Packages.pynitrokey.dist)
- python312Packages.aws-adfs
- python312Packages.aws-adfs.dist
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.nitrokey
- python312Packages.nitrokey.dist
- python312Packages.pynitrokey
- python312Packages.pynitrokey.dist
- python313Packages.nitrokey
- python313Packages.nitrokey.dist

  :white_check_mark: 159 packages built:

- authentik
- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- froide-govplan
- froide-govplan.dist
- gen-oath-safe
- gimme-aws-creds
- gimme-aws-creds.dist
- glitchtip
- healthchecks
- home-assistant-component-tests.asuswrt
- lasuite-docs
- lasuite-docs.dist
- mailman-web
- mailman-web.dist
- mailmanPackages.hyperkitty
- mailmanPackages.hyperkitty.dist
- mailmanPackages.postorius
- mailmanPackages.postorius.dist
- netbox
- onlykey-agent
- onlykey-agent.dist
- onlykey-cli
- onlykey-cli.dist
- peering-manager
- pretalx
- pretalx.dist
- pretalx.static
- python312Packages.aioasuswrt
- python312Packages.aioasuswrt.dist
- python312Packages.asyncssh
- python312Packages.asyncssh.dist
- python312Packages.ctap-keyring-device
- python312Packages.ctap-keyring-device.dist
- python312Packages.dj-rest-auth
- python312Packages.dj-rest-auth.dist
- python312Packages.django-allauth
- python312Packages.django-allauth.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.django-mfa3
- python312Packages.django-mfa3.dist
- python312Packages.drf-spectacular
- python312Packages.drf-spectacular.dist
- python312Packages.drf-standardized-errors
- python312Packages.drf-standardized-errors.dist
- python312Packages.dvc
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.dvc-ssh
- python312Packages.dvc-ssh.dist
- python312Packages.dvc.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.fido2
- python312Packages.fido2.dist
- python312Packages.gto
- python312Packages.gto.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.onlykey-solo-python
- python312Packages.onlykey-solo-python.dist
- python312Packages.scmrepo
- python312Packages.scmrepo.dist
- python312Packages.spyder
- python312Packages.spyder.dist
- python312Packages.sshfs
- python312Packages.sshfs.dist
- python313Packages.aioasuswrt
- python313Packages.aioasuswrt.dist
- python313Packages.asyncssh
- python313Packages.asyncssh.dist
- python313Packages.ctap-keyring-device
- python313Packages.ctap-keyring-device.dist
- python313Packages.dj-rest-auth
- python313Packages.dj-rest-auth.dist
- python313Packages.django-allauth
- python313Packages.django-allauth.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.django-mfa3
- python313Packages.django-mfa3.dist
- python313Packages.drf-spectacular
- python313Packages.drf-spectacular.dist
- python313Packages.drf-standardized-errors
- python313Packages.drf-standardized-errors.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvc-ssh
- python313Packages.dvc-ssh.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.fido2
- python313Packages.fido2.dist
- python313Packages.gto
- python313Packages.gto.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist
- python313Packages.onlykey-solo-python
- python313Packages.onlykey-solo-python.dist
- python313Packages.scmrepo
- python313Packages.scmrepo.dist
- spyder (python313Packages.spyder)
- spyder.dist (python313Packages.spyder.dist)
- python313Packages.sshfs
- python313Packages.sshfs.dist
- tandoor-recipes
- weblate
- weblate.dist
- weblate.static
- yubikey-manager
- yubikey-manager.dist
- yubioath-flutter
- yubioath-flutter.debug
- yubioath-flutter.pubcache
