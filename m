From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_lib/licenses:_mark_`watcom`_as_non=E2=80=90Free?=
Date: Thu, 31 Oct 2024 14:05:26 +0000
Message-ID: <352608.r2408079187@nixpkgs.nixlore.dev>
In-Reply-To: <352608@nixpkgs.nixlore.dev>
References: <352608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352608#pullrequestreview-2408079187
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only affects watcom, uasm and through that virtualbox and 7zz. That alone doesn't sound bad at all.

7zz could be a problem as it affects some kde games and composer https://github.com/NixOS/nixpkgs/blob/862fc0e4ce08540cbd044707d0a8108ed30b3893/pkgs/development/php-packages/composer/default.nix#L102

Maybe we can just swap it out for something else?
