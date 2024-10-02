From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: add mdDoc back in to provide proper warning; set explicit timeline for removal
Date: Wed, 02 Oct 2024 00:37:43 +0000
Message-ID: <304277.c2387322422@nixpkgs.nixlore.dev>
In-Reply-To: <304277@nixpkgs.nixlore.dev>
References: <304277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304277#issuecomment-2387322422
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that the explicit timeline (`lib.mdDoc will be removed from nixpkgs in 24.11`) was introduced in this issue I wanted to ask whether there are plans to actually remove it, given that the release preparations for 24.11 are currently ongoing.?

The only consumer of `lib.mdDoc` that I currently know of (colmena) has ~~code checking for its existence and falls back to an identity function for its implementation~~ *removed this recently*, so at least in my (comparatively small? I guess?) codebase removal is absolutely feasible though I don't know much about code outside that.
Either way getting that message on 24.11 might cause confusion, so removal or adjusting the warning text would be cool.
