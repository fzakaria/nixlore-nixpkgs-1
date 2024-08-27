From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {prisma,prisma-engines}: 5.16.1 -> 5.18.0
Date: Tue, 27 Aug 2024 20:44:27 +0000
Message-ID: <337521.rc1733493541@nixpkgs.nixlore.dev>
In-Reply-To: <337521.patch.dcbcaee4cf05@nixpkgs.nixlore.dev>
References: <337521@nixpkgs.nixlore.dev> <337521.patch.dcbcaee4cf05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337521#discussion_r1733493541
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
> @@ -81407,66 +81344,6 @@ in
> [...]
> -      description = "Prisma Language Server";
> -      homepage = "https://github.com/prisma/language-tools#readme";
> -      license = "Apache-2.0";
> -    };
> -    production = true;
> -    bypassCache = true;
> -    reconstructLock = true;
> -  };

I don't know how to re-generate this file without touching unrelated packages. I manually deleted all the `prisma` references, but I'm sure there are probably some zombie dependencies left as a result. Let me know if there's a better way to do this.
