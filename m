From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: assert postgresql is below v17
Date: Sun, 22 Jun 2025 15:23:19 +0000
Message-ID: <418962.r2948226095@nixpkgs.nixlore.dev>
In-Reply-To: <418962@nixpkgs.nixlore.dev>
References: <418962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418962#pullrequestreview-2948226095
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> immich, which still needs PostgreSQL 16.

The source for that is that the test broke? Or do we have an upstream issue?

How about we add an assertion that the postgres version is less than 17? That way we don't interfere with people setting a version below 16.
