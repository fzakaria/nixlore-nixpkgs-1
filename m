From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/users: `initialPassword` and `password` behave the same
Date: Thu, 19 Jun 2025 02:10:49 +0000
Message-ID: <417727.c2986355933@nixpkgs.nixlore.dev>
In-Reply-To: <417727@nixpkgs.nixlore.dev>
References: <417727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417727#issuecomment-2986355933
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would expect that password would overwrite the existing one 😅

Me too. And in fact I managed to temporarily lock myself out of a system of mine because of this unexpected behavior (and not realizing that I wasn't setting `mutableUsers = false`).
