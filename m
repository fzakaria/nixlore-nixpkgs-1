From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: refresh collation version before creating database
Date: Tue, 18 Jun 2024 21:53:18 +0000
Message-ID: <320323.c2177141970@nixpkgs.nixlore.dev>
In-Reply-To: <320323@nixpkgs.nixlore.dev>
References: <320323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320323#issuecomment-2177141970
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the correct solution is to write upgrade notes for that.

Neither locking all DBs on a reindex for everythign in a DB is reasonable nor having all of the disk space eaten up when doing it concurrently.

fwiw to me, this is yet another sign that this ensure* stuff is problematic.
