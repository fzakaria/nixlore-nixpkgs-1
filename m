From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {prisma,prisma-engines}: 5.16.1 -> 5.18.0
Date: Tue, 27 Aug 2024 09:34:12 +0000
Message-ID: <337521.rc1732482516@nixpkgs.nixlore.dev>
In-Reply-To: <337521.rc1731624574@nixpkgs.nixlore.dev>
References: <337521@nixpkgs.nixlore.dev> <337521.rc1731624574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337521#discussion_r1732482516
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
> @@ -14,13 +14,13 @@
>  # function correctly.

> All this nodePackages stuff is a pain to update. It might be easier to move prisma into a regular package.

Unfortunately it's not easy at all (because of pnpm) — but it needs to be done anyway indeed.
