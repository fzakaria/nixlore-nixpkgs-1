From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyglet: add darwin support
Date: Wed, 25 Jun 2025 15:23:21 +0000
Message-ID: <418779.c3005190255@nixpkgs.nixlore.dev>
In-Reply-To: <418779@nixpkgs.nixlore.dev>
References: <418779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418779#issuecomment-3005190255
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Prince213 Done. But as a dependent package now enabled by pyglet that are broken but not marked as such, it will inevitably result in build failures in `nixpkgs-review`- I'm hoping this doesn't block merges

It's acceptable I think, but if you feel like marking as broken then you should state that in the PR title as it's not obvious at first sight.
