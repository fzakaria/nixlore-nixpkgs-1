From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages: replace custom installPhase with buildPostgresqlExtension helper
Date: Mon, 30 Sep 2024 20:54:39 +0000
Message-ID: <344039.c2384127852@nixpkgs.nixlore.dev>
In-Reply-To: <344039@nixpkgs.nixlore.dev>
References: <344039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344039#issuecomment-2384127852
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's what I started with, patching the PGXS Makefiles that PostgreSQL provides

So after taking another look at the Makefiles of some postgresql extensions I see what you mean and I have to agree.

Let's stick to the approach. There are still a few minor things to be done (and perhaps the postgis maintainers @NixOS/geospatial @MarcWeber also want to take a look), then we can ship this.
