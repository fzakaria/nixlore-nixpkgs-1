From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `octave.withPackages(ps: [ps.netcdf])` fails to build
Date: Thu, 26 Sep 2024 15:30:27 +0000
Message-ID: <328389.c2377298886@nixpkgs.nixlore.dev>
In-Reply-To: <328389@nixpkgs.nixlore.dev>
References: <328389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328389#issuecomment-2377298886
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think so? #304092 seems to have failing unit tests. But ncarray does rely on netcdf, so there may be interplay there.
