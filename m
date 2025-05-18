From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/i18n: non UTF-8 locales are broken
Date: Sun, 18 May 2025 09:36:21 +0000
Message-ID: <404758.c2888886841@nixpkgs.nixlore.dev>
In-Reply-To: <404758@nixpkgs.nixlore.dev>
References: <404758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404758#issuecomment-2888886841
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * Add the `/UTF-8` suffix to locales specified in `extraLocaleSettings` and `defaultLocale`, when computing `aggregatedLocales`.
> 
> But it's already doing that, and that's why we have this issue in the first place.

Indeed it is doing that, but the user has faced the issue with `extraLocales`, not `extraLocaleSettings`. But never mind, I have a more versatile proposal:

- https://github.com/NixOS/nixpkgs/pull/408307
