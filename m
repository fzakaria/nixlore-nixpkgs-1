From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {prisma,prisma-engines}: 5.16.1 -> 5.18.0
Date: Tue, 27 Aug 2024 09:15:34 +0000
Message-ID: <337521.rc1732453627@nixpkgs.nixlore.dev>
In-Reply-To: <337521.rc1731624574@nixpkgs.nixlore.dev>
References: <337521@nixpkgs.nixlore.dev> <337521.rc1731624574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337521#discussion_r1732453627
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
> @@ -14,13 +14,13 @@
>  # function correctly.

I second this: with this current fix, `nodePackages.prisma` becomes unbuildable because of a wrong hash in `pkgs/development/node-packages/overrides.nix`. Setting the good hash allow me to build `nodePackages.prisma` and to update `pingvin-share`, which is based on prisma
