From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: fix transitive dependencies
Date: Wed, 17 Jan 2024 08:16:18 +0000
Message-ID: <281213.c1895303218@nixpkgs.nixlore.dev>
In-Reply-To: <281213@nixpkgs.nixlore.dev>
References: <281213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281213#issuecomment-1895303218
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that the issue comes from this breaking change that took place in https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574/40?page=2, most likely due to this commit : [8f3162f](https://github.com/NixOS/nixpkgs/commit/8f3162f83fcccf26bf50c55ff960fd2dee5264b2)

Ahh! That seem to make sense. :) 

@AkechiShiro can you review, so we can merge the fix to get it building on main again?
