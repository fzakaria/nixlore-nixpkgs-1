From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {prisma,prisma-engines}: 5.16.1 -> 5.18.0
Date: Fri, 30 Aug 2024 19:10:15 +0000
Message-ID: <337521.c2322179968@nixpkgs.nixlore.dev>
In-Reply-To: <337521@nixpkgs.nixlore.dev>
References: <337521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337521#issuecomment-2322179968
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I resolved all the issues.

Installing workspace packages is really janky without `pnpm deploy`. This was the best I could do given my knowledge of `pnpm`/`npm`.

I'm keeping the package at `v5.18.0` until https://github.com/prisma/prisma-engines/pull/4992 is tagged.
