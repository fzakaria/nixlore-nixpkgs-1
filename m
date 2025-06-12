From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.django_5: 5.1 -> 5.2
Date: Thu, 12 Jun 2025 05:43:32 +0000
Message-ID: <416022.c2965193324@nixpkgs.nixlore.dev>
In-Reply-To: <416022@nixpkgs.nixlore.dev>
References: <416022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416022#issuecomment-2965193324
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 416022`
Commit: `e603212328a976b952b1f9cc54e4c305e8c0238c`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_1

  :x: 9 packages failed to build:

- authentik
- paperless-ngx
- paperless-ngx.dist
- pretalx
- pretalx.dist
- pretalx.static
- weblate
- weblate.dist
- weblate.static

  :white_check_mark: 53 packages built:

- glitchtip
- healthchecks
- netbox (netbox_4_2)
- python312Packages.django-apscheduler
- python312Packages.django-apscheduler.dist
- python312Packages.django-postgres-partition
- python312Packages.django-postgres-partition.dist
- python312Packages.django_5
- python312Packages.django_5.dist
- python312Packages.netbox-attachments
- python312Packages.netbox-attachments.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-contract
- python312Packages.netbox-contract.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-floorplan-plugin
- python312Packages.netbox-floorplan-plugin.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-napalm-plugin
- python312Packages.netbox-napalm-plugin.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.netbox-topology-views
- python312Packages.netbox-topology-views.dist
- python313Packages.django-apscheduler
- python313Packages.django-apscheduler.dist
- python313Packages.django-postgres-partition
- python313Packages.django-postgres-partition.dist
- python313Packages.django_5
- python313Packages.django_5.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist

---

Error logs: `x86_64-linux`

paperless-ngx
<pre>processing file django.po in /build/source/src/locale/da_DK/LC_MESSAGES
processing file django.po in /build/source/src/locale/xh_ZA/LC_MESSAGES
processing file django.po in /build/source/src/locale/el_GR/LC_MESSAGES
processing file django.po in /build/source/src/locale/vi_VN/LC_MESSAGES
processing file django.po in /build/source/src/locale/de_DE/LC_MESSAGES
processing file django.po in /build/source/src/locale/hr_HR/LC_MESSAGES
processing file django.po in /build/source/src/locale/la_LA/LC_MESSAGES
processing file django.po in /build/source/src/locale/ja_JP/LC_MESSAGES
processing file django.po in /build/source/src/locale/th_TH/LC_MESSAGES
processing file django.po in /build/source/src/locale/pt_BR/LC_MESSAGES
/build/source/dist /build/source
Unpacking to: unpacked/paperless_ngx-2.16.3...OK
Repacking wheel as ./paperless_ngx-2.16.3-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for paperless_ngx-2.16.3-py3-none-any.whl
  - django~=5.1.7 not satisfied by version 5.2.3</pre>

pretalx
<pre>processing file django.po in /build/source/build/lib/pretalx/locale/ru/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/de_DE/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/cs/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/vi/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/ko/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/ja_JP/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/pt_BR/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/ca/LC_MESSAGES

436 static files copied to '/build/source/src/static.dist', 1092 post-processed.
/build/source/dist /build/source
Unpacking to: unpacked/pretalx-2025.1.0...OK
Repacking wheel as ./pretalx-2025.1.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pretalx-2025.1.0-py3-none-any.whl
  - django~=5.1.0 not satisfied by version 5.2.3</pre>
