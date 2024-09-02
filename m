From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] weblate: address additional review on package and dependencies
Date: Mon, 02 Sep 2024 10:10:32 +0000
Message-ID: <338217.c2324349549@nixpkgs.nixlore.dev>
In-Reply-To: <338217@nixpkgs.nixlore.dev>
References: <338217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338217#issuecomment-2324349549
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went through and double-checked all the licenses introduced by https://github.com/NixOS/nixpkgs/pull/325541 and https://github.com/NixOS/nixpkgs/pull/334849:

- weblate
- aeidon
- ahocorasick-rs
- celery
- django-crispy-bootstrap3
- phply
- pyicumessageformat
- siphashc
- translate-toolkit
- translation-finder
- weblate-language-data
- weblate-schemas
- cyrtranslit
- django-otp-webauthn

I actually had to fix the license for `siphashc` and extend the one for `weblate` itself, as some Python files use MIT.

Weblate vendors in a few dependencies with licenses such as `Apache-2.0` and `BSD-3-Clause`, do we mention vendored dependencies in `licenses`?

As laid out in https://github.com/NixOS/nixpkgs/pull/338217#discussion_r1740646403, I'd leave CC0 licenses in files like `SECURITY.md` or CI configuration off for now. Or what do you think?

~~Will squash commits later when approved.~~
