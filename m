From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {prisma,prisma-engines}: 5.16.1 -> 5.18.0
Date: Tue, 27 Aug 2024 00:17:58 +0000
Message-ID: <337521.rc1731966010@nixpkgs.nixlore.dev>
In-Reply-To: <337521.rc1731624574@nixpkgs.nixlore.dev>
References: <337521@nixpkgs.nixlore.dev> <337521.rc1731624574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337521#discussion_r1731966010
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
> @@ -14,13 +14,13 @@
>  # function correctly.

Possible to update the nodePackages.prisma, as well, or keep the same version of engines and just modify the cargo lock with updated times dependency? 

EDIT: Looking at the associated PR in their repo, it does seem like there were more changes required from the updated codebase for latest Rust... :S
