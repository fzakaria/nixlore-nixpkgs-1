From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {prisma,prisma-engines}: 5.16.1 -> 5.18.0
Date: Sat, 31 Aug 2024 19:24:07 +0000
Message-ID: <337521.c2323022673@nixpkgs.nixlore.dev>
In-Reply-To: <337521@nixpkgs.nixlore.dev>
References: <337521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337521#issuecomment-2323022673
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with the `nodePackages` ecosystem, but due to this PR, downstream `nixvim` broke (see https://github.com/nix-community/nixvim/issues/2125) . Maybe it would be possible to set an alias from the `nodePackages.prisma` to `prisma`  next time?
