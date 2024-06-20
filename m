From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.intl: icu64 -> icu73
Date: Thu, 20 Jun 2024 20:48:14 +0000
Message-ID: <276054.c2181538195@nixpkgs.nixlore.dev>
In-Reply-To: <276054@nixpkgs.nixlore.dev>
References: <276054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276054#issuecomment-2181538195
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`phpcbf` and `phpcs` have been replaced by `php-codesniffer`: https://github.com/NixOS/nixpkgs/blob/a426306755afc17c420612523dfce9fa4190a977/pkgs/top-level/php-packages.nix#L225-L228
`drush` can no longer be used as a standalone tool: https://github.com/NixOS/nixpkgs/blob/a426306755afc17c420612523dfce9fa4190a977/pkgs/top-level/aliases.nix#L287-L289
