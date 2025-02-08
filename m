From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: timidity on *-darwin (noBrokenSymlinks and symlink permissions)
Date: Sat, 08 Feb 2025 19:52:52 +0000
Message-ID: <380436.c2645919742@nixpkgs.nixlore.dev>
In-Reply-To: <380436@nixpkgs.nixlore.dev>
References: <380436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380436#issuecomment-2645919742
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One other thing I forgot to mention: The source URL for that instruments tarball (http://www.csee.umbc.edu/pub/midia/instruments.tar.gz) is now redirecting to https://news.cs.umbc.edu/pub/midia/instruments.tar.gz, which gets a 404. (It's not causing errors yet because cache.nixos.org still has it.) The actual current URL seems to be <https://courses.cs.umbc.edu/pub/midia/instruments.tar.gz>. ~~Should I add that into #380440, or open a separate PR for it?~~ **Edit**: Resolved in <https://github.com/NixOS/nixpkgs/pull/380440#issuecomment-2646109700>.
