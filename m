From: "gileri" <gileri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use database port for psql immich.nix
Date: Sat, 28 Dec 2024 18:14:15 +0000
Message-ID: <368575.c2564394644@nixpkgs.nixlore.dev>
In-Reply-To: <368575@nixpkgs.nixlore.dev>
References: <368575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368575#issuecomment-2564394644
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes look okay to me.

>if the non-default port implies the use of an external database setup, disabling the database initialization step entirely might be more appropriate.

This is addressed by `cfg.database.enable`, so it shouldn't be a problem.

As explained by the ofborg check, the pull request should target either `master` or `release-*` branches.
