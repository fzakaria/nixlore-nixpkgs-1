From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] timidity: fix symlink permissions for Darwin build
Date: Sat, 08 Feb 2025 20:24:57 +0000
Message-ID: <380440.c2645929170@nixpkgs.nixlore.dev>
In-Reply-To: <380440@nixpkgs.nixlore.dev>
References: <380440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380440#issuecomment-2645929170
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One other thing I forgot to mention: The source URL for that instruments tarball (http://www.csee.umbc.edu/pub/midia/instruments.tar.gz) is now redirecting to https://news.cs.umbc.edu/pub/midia/instruments.tar.gz, which gets a 404. (It's not causing errors yet because cache.nixos.org still has it.) The actual current URL seems to be <https://courses.cs.umbc.edu/pub/midia/instruments.tar.gz>. Should I add that into this PR, or open a separate PR for it?
