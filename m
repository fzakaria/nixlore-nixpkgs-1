From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.20.5 -> 1.21.1
Date: Mon, 27 Nov 2023 12:26:14 +0000
Message-ID: <267531.c1827739659@nixpkgs.nixlore.dev>
In-Reply-To: <267531@nixpkgs.nixlore.dev>
References: <267531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267531#issuecomment-1827739659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think only those two things are relevant, the other changes are minor breaking ones and usually we don't mention them.

> * Custom themes and other assets that were previously stored in `custom/public/*` now belong in `custom/public/assets/*`
> * New instances of Gitea using MySQL now ignore the `[database].CHARSET` config option and always use the `utf8mb4` charset, existing instances should migrate via the `gitea doctor convert` CLI command

Also please update to https://github.com/go-gitea/gitea/releases/tag/v1.21.1
