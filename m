From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.django_5: 5.1.1 -> 5.1.2
Date: Thu, 10 Oct 2024 16:42:45 +0000
Message-ID: <347740.c2405590949@nixpkgs.nixlore.dev>
In-Reply-To: <347740@nixpkgs.nixlore.dev>
References: <347740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347740#issuecomment-2405590949
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 347740`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- weblate
- weblate.dist
- weblate.static

  :white_check_mark: 5 packages built:

- healthchecks
- python311Packages.django_5
- python311Packages.django_5.dist
- python312Packages.django_5
- python312Packages.django_5.dist

---

> Checking runtime dependencies for Weblate-5.7.2-py3-none-any.whl
>   - rapidfuzz<3.10,>=2.6.0 not satisfied by version 3.10.0
