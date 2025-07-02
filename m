From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: backport patch for GHSA-f946-j5j2-4w5m
Date: Wed, 02 Jul 2025 14:09:19 +0000
Message-ID: <421774.c3028028010@nixpkgs.nixlore.dev>
In-Reply-To: <421774@nixpkgs.nixlore.dev>
References: <421774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421774#issuecomment-3028028010
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the exact same patch as upstream, see https://github.com/jqlang/jq/commit/5e159b34b179417e3e0404108190a2ac7d65611c.
Whether this is exploitable in the real world is questionable, as it was discovered specifically on the fuzz build which uses slightly different compile options. But using the limit deemed safe by upstream shouldn't actually *break* anything.
