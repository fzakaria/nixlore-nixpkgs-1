From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyglet: add darwin support
Date: Wed, 25 Jun 2025 15:17:13 +0000
Message-ID: <418779.c3005171310@nixpkgs.nixlore.dev>
In-Reply-To: <418779@nixpkgs.nixlore.dev>
References: <418779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418779#issuecomment-3005171310
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Prince213 Done. But as a dependent package now enabled by pyglet that are broken but not marked as such, it will inevitably result in build failures in `nixpkgs-review`- I'm hoping this doesn't block merges
