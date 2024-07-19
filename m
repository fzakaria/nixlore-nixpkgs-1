From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: interface backport and small fixes
Date: Fri, 19 Jul 2024 14:55:42 +0000
Message-ID: <328413.c2239403761@nixpkgs.nixlore.dev>
In-Reply-To: <328413@nixpkgs.nixlore.dev>
References: <328413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328413#issuecomment-2239403761
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You're targeting master instead of the release.

Isn't it preferred to keep the same history for packages between `master`, `unstable` and `release`? 

My idea was that this was going to get merged into `master`, and then I'd manually backport it with the old interfaces still there. *(With the only exception of `arches` since it never ended up in `release` in the first place)*
