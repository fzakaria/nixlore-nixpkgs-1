From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixODBCDrivers.psql: replace with pkgs.psqlodbc, fix qtbase build
Date: Mon, 05 Aug 2024 13:23:18 +0000
Message-ID: <332329.c2269070113@nixpkgs.nixlore.dev>
In-Reply-To: <332329@nixpkgs.nixlore.dev>
References: <332329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332329#issuecomment-2269070113
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais oh _that's_ what this module is for.

So,
* do you happen to know if qtbase with `pkgs.psqlodbc` is fine? It seems to even build on Darwin now. If so, we should do that to fix QT on staging.
* for the unixODBC vs iodbc thing I don't think I'm qualified to make a call. What's your opinion on that matter? Or do you know who we should poke on this?
