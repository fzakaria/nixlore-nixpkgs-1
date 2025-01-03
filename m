From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Renaming error: option `services.forgejo.settings.DEFAULT.APP_NAME' does not exist.
Date: Fri, 03 Jan 2025 22:08:41 +0000
Message-ID: <370728.c2569878122@nixpkgs.nixlore.dev>
In-Reply-To: <370728@nixpkgs.nixlore.dev>
References: <370728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370728#issuecomment-2569878122
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see a typo and this is a valid configuration option. https://forgejo.org/docs/latest/admin/config-cheat-sheet/#overall-default

Maybe the issue is that we need an explicit option for the renamed option, rather than the implicit format type.
