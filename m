From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix lints `Arg to lib.optional is a list` `*Flags not a list`
Date: Wed, 28 Aug 2024 15:10:05 +0000
Message-ID: <337743.c2315634252@nixpkgs.nixlore.dev>
In-Reply-To: <337743@nixpkgs.nixlore.dev>
References: <337743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337743#issuecomment-2315634252
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is missing some explanation - shouldn't these which add a list with a single element not keep `lib.optional`, but remove the surrounding list?

I would keep `lib.optionals` by default because it requires the brackets. This is easier for everybody (especially newcomers) to understand what's the returned value.
