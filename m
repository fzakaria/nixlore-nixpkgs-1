From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Cronie: a new cron
Date: Fri, 23 Aug 2024 16:15:50 +0000
Message-ID: <336670.c2307400048@nixpkgs.nixlore.dev>
In-Reply-To: <336670@nixpkgs.nixlore.dev>
References: <336670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336670#issuecomment-2307400048
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thiagokokada what do you think about setting cronie as default cron, instead of isc-cron?

I think we should do, but probably in another PR with tests, release notes and module changes.

For now I think introducing just cronie is better.
