From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glances: 4.0.6 -> 4.0.7
Date: Mon, 03 Jun 2024 01:04:16 +0000
Message-ID: <316211.c2144102238@nixpkgs.nixlore.dev>
In-Reply-To: <316211@nixpkgs.nixlore.dev>
References: <316211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316211#issuecomment-2144102238
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Glances 4.0.6 and 4.0.7 now need fastapi as a dependency for a webserver

Broken by #314717. Added my changes from #311797.
