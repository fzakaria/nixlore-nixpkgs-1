From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.django_5: 5.1.4 -> 5.1.5
Date: Wed, 15 Jan 2025 13:12:21 +0000
Message-ID: <373794.c2592824635@nixpkgs.nixlore.dev>
In-Reply-To: <373794@nixpkgs.nixlore.dev>
References: <373794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373794#issuecomment-2592824635
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weblate broken due to unrelated pinning:
```
> Checking runtime dependencies for weblate-5.8.3-py3-none-any.whl
>   - packaging<24.2,>=22 not satisfied by version 24.2
>   - rapidfuzz<3.11,>=3.8.0 not satisfied by version 3.11.0
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 373794`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_0

  :x: 3 packages failed to build:

- weblate
- weblate.dist
- weblate.static

  :white_check_mark: 34 packages built:

- healthchecks
- netbox (netbox_4_1)
- paperless-ngx
- pretalx
- pretalx.dist
- pretalx.static
- python312Packages.django-apscheduler
- python312Packages.django-apscheduler.dist
- python312Packages.django_5
- python312Packages.django_5.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python313Packages.django-apscheduler
- python313Packages.django-apscheduler.dist
- python313Packages.django_5
- python313Packages.django_5.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
