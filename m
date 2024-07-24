From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] datalad-gooey: init at unstable-2024-02-20
Date: Wed, 24 Jul 2024 05:53:31 +0000
Message-ID: <329403.c2246960336@nixpkgs.nixlore.dev>
In-Reply-To: <329403@nixpkgs.nixlore.dev>
References: <329403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329403#issuecomment-2246960336
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, I think you forgot to add datalad-gooey to `pkgs/top-level/all-packages.nix`?

It resides in `pkgs/by-name` and therefore does not need an entry in `all-packages`
