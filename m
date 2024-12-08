From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Not propagating python by default when using buildPythonApplication
Date: Sun, 08 Dec 2024 19:24:53 +0000
Message-ID: <361662.c2526342215@nixpkgs.nixlore.dev>
In-Reply-To: <361662@nixpkgs.nixlore.dev>
References: <361662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361662#issuecomment-2526342215
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is propagating really important here?

No, and after something like https://github.com/NixOS/nixpkgs/pull/272179 is merged we could stop propagating.
Some packages, e.g. poetry, fix this manually:
https://github.com/NixOS/nixpkgs/blob/73b9f2d20bea97d5bd6c8158f3a388ef40ac97c5/pkgs/by-name/po/poetry/package.nix#L50-L52
