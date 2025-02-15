From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] weblate: 5.9.2 -> 5.10
Date: Sat, 15 Feb 2025 16:38:10 +0000
Message-ID: <382341.c2660996360@nixpkgs.nixlore.dev>
In-Reply-To: <382341@nixpkgs.nixlore.dev>
References: <382341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382341#issuecomment-2660996360
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failures are on master.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 382341`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.django-allauth-2fa
- python312Packages.django-allauth-2fa.dist
- python313Packages.django-allauth-2fa
- python313Packages.django-allauth-2fa.dist

  :white_check_mark: 29 packages built:

- pretix
- pretix.dist
- python312Packages.django-otp
- python312Packages.django-otp-webauthn
- python312Packages.django-otp-webauthn.dist
- python312Packages.django-otp.dist
- python312Packages.django-two-factor-auth
- python312Packages.django-two-factor-auth.dist
- python312Packages.drf-standardized-errors
- python312Packages.drf-standardized-errors.dist
- python312Packages.translation-finder
- python312Packages.translation-finder.dist
- python312Packages.weblate-language-data
- python312Packages.weblate-language-data.dist
- python313Packages.django-otp
- python313Packages.django-otp-webauthn
- python313Packages.django-otp-webauthn.dist
- python313Packages.django-otp.dist
- python313Packages.django-two-factor-auth
- python313Packages.django-two-factor-auth.dist
- python313Packages.drf-standardized-errors
- python313Packages.drf-standardized-errors.dist
- python313Packages.translation-finder
- python313Packages.translation-finder.dist
- python313Packages.weblate-language-data
- python313Packages.weblate-language-data.dist
- weblate
- weblate.dist
- weblate.static
