From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qsv: enable all features, qsvlite: init
Date: Sat, 24 May 2025 11:40:13 +0000
Message-ID: <407590.c2906787889@nixpkgs.nixlore.dev>
In-Reply-To: <407590@nixpkgs.nixlore.dev>
References: <407590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407590#issuecomment-2906787889
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's somewhat breaking.

It isn't breaking, like at all. This is what the upstream package has by default and what users expect to get when they install this package.

> And we have more `-full` aliases for such senarios.

I'm following the upstream naming here. We have [plenty](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=-lite) of `-lite` packages as well.
