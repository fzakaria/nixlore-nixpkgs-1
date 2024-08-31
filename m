From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {prisma,prisma-engines}: 5.16.1 -> 5.18.0
Date: Sat, 31 Aug 2024 19:47:00 +0000
Message-ID: <337521.c2323027343@nixpkgs.nixlore.dev>
In-Reply-To: <337521@nixpkgs.nixlore.dev>
References: <337521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337521#issuecomment-2323027343
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it would be possible to set an alias from the `nodePackages.prisma` to `prisma` next time?

My understanding of package renames is that there should always be an alias/deprecation period, such that users upgrading from (e.g.) 24.05->24.11 would have chance to migrate without their config immediately breaking.
