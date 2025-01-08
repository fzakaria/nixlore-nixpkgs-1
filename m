From: "emgre" <emgre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PostgreSQL hardening option invalid when `dataDir` is set to `/var/lib/postgresql`
Date: Wed, 08 Jan 2025 14:06:13 +0000
Message-ID: <371680.c2577757128@nixpkgs.nixlore.dev>
In-Reply-To: <371680@nixpkgs.nixlore.dev>
References: <371680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371680#issuecomment-2577757128
X-GitHub-Login: emgre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The link in OP is actually to a revision and line, it's about line 663.

Yes, sorry for the typo. I was talking about line 663. I edited my original description accordingly.

> That being said, is ReadWritePaths set correctly?

No, if `dataDir = "/var/lib/postgresql"`, then `ReadWritePaths` is not set and `StateDirectory` is not set neither, so PostgreSQL can't write anything on disk.
