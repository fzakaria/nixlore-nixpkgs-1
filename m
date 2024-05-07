From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages: update on 2024-05-06
Date: Tue, 07 May 2024 07:25:18 +0000
Message-ID: <309539.c2097626441@nixpkgs.nixlore.dev>
In-Reply-To: <309539@nixpkgs.nixlore.dev>
References: <309539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309539#issuecomment-2097626441
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've added rtp.nvim to staging already. A bunch of updates here are going to conflict I guess. Either rebase on staging or we can wait for staging to reach master and bump the leaf packages you want. With 24.05 closing in, let's stop bumping packages for a while and focus on fixing the broken ones (I know I broke the openresty ones ^^'').

Ok understood. I will close this PR then.
I specifically wanted to update luasnip but I will do it individually in a separate PR.
