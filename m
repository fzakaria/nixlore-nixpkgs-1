From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.oauth{,2}: drop
Date: Sat, 17 May 2025 00:07:19 +0000
Message-ID: <407672.c2887868895@nixpkgs.nixlore.dev>
In-Reply-To: <407672@nixpkgs.nixlore.dev>
References: <407672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407672#issuecomment-2887868895
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dropped `oauth2` too.

The only reference I could find in public repos where people were using it semi-recently was this:
https://github.com/mayflower/nixexprs/blob/96d17d5aab0276b07d655ef8caaa5de96d5249df/modules/opsdroid.nix#L72
(It's only just an example text, but it is possible that some people rely on this)
(In any case, people they can just package it for themselves if they need it)
