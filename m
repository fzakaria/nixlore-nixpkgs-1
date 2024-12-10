From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ente-auth: 4.0.2 -> 4.1.6
Date: Tue, 10 Dec 2024 20:04:14 +0000
Message-ID: <357503.c2532754012@nixpkgs.nixlore.dev>
In-Reply-To: <357503@nixpkgs.nixlore.dev>
References: <357503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357503#issuecomment-2532754012
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how I originally came to the conclusion the data directory was renamed, but after testing 4.1.6, the data directory is `$XDG_DATA_HOME/io.ente.auth` before _and_ after update, so downgrading is possible from 4.1.0+ to 4.0.2 after all and seems to work without problems (I went back and forth between the two versions to test).

We might want to backport 4.1.6 and just symlink or rename the binary then.

Edit: the binary is now symlinked to the old name for backwards compatibility
