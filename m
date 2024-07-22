From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages: add updateScript's
Date: Mon, 22 Jul 2024 23:37:13 +0000
Message-ID: <329005.c2243986227@nixpkgs.nixlore.dev>
In-Reply-To: <329005@nixpkgs.nixlore.dev>
References: <329005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329005#issuecomment-2243986227
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> adds more maintenance burden to them

This is already part of the maintenance burden.
Ryanbot auto-updates various packages without explicitly asking their maintainers - indeed it updates various packages without an explicit `updateScript`.

I would argue the autoupdate in fact relieves the burden, since the hash update is done by a machine.
