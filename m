From: "Al2Klimov" <Al2Klimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icingaweb2: include schema dir in $out/
Date: Wed, 06 Aug 2025 13:14:19 +0000
Message-ID: <380065.c3160131743@nixpkgs.nixlore.dev>
In-Reply-To: <380065@nixpkgs.nixlore.dev>
References: <380065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380065#issuecomment-3160131743
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is useful for importing it into MySQL, especially automatically via the mysql module.

OK, admittedly `"${pkgs.icingaweb2.src}/schema/mysql.schema.sql"` just works. (Not bad, NixOS!)

> Icinga Web's DB migration hook expects schema/ directly in /nix/store/\*-icingaweb2-\*/

However, this argument stays.
