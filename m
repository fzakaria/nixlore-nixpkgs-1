From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: mark cross as broken
Date: Fri, 04 Jul 2025 16:21:50 +0000
Message-ID: <394291.r2987789426@nixpkgs.nixlore.dev>
In-Reply-To: <394291@nixpkgs.nixlore.dev>
References: <394291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394291#pullrequestreview-2987789426
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, nice to know that this is the way to do this (and not via something like `hostPlatform != buildPlatform'. I'm also glad to hear people are cross compiling such leaf packages. As a fan of cross compilation, how did you end up cross compiling it?

P.S Let's give @markuskowa a day or 2 to respond.

Reviewed-by: doronbehar <doronbehar@users.noreply.github.com>
