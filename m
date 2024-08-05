From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixODBCDrivers.psql: replace with pkgs.psqlodbc, fix qtbase build
Date: Mon, 05 Aug 2024 10:17:18 +0000
Message-ID: <332329.c2268716259@nixpkgs.nixlore.dev>
In-Reply-To: <332329@nixpkgs.nixlore.dev>
References: <332329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332329#issuecomment-2268716259
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My understanding is that it's not quite the same — I've heard that some programs only work with unixodbc, and others only work with iodbc. I'm not sure if that's relevant for any of the packages we have using it.

According to quick ripgrep for unixODBCDrivers the only consumer seems to be qtbase?
Any specific program you have in mind?

Regarding Darwin: will check first if psqlodbc would build there right now.

Fallback plan if none of that works out: pin postgresql for unixODBCDrivers to an older major and find a maintainer for that stuff that can take care of that stuff.
