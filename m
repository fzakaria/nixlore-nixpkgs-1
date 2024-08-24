From: "dtiderko" <dtiderko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {tvheadend,antennas}: drop
Date: Sat, 24 Aug 2024 18:27:53 +0000
Message-ID: <336395.c2308486130@nixpkgs.nixlore.dev>
In-Reply-To: <336395@nixpkgs.nixlore.dev>
References: <336395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336395#issuecomment-2308486130
X-GitHub-Login: dtiderko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Leaving the package without a maintainer seems like the best solution. Maybe someone will start maintaining it in the future. But in the meantime, other people who need this package, or at least the module, will not have the unnecessary problems that would be caused by removing both packages.

As for TVHeadend, I have never had anything to do with it and only know that it has something to do with TV channels. I just upgraded an old server from Ubuntu to NixOS. But maybe you could add some kind of switch that would allow you to use either the legacy v4.2 or the latest supported version. In theory, this would satisfy both parties, unless I am forgetting something.
