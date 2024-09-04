From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pgbouncer: add services.pgbouncer.settings option
Date: Wed, 04 Sep 2024 10:19:05 +0000
Message-ID: <308700.r2279641703@nixpkgs.nixlore.dev>
In-Reply-To: <308700@nixpkgs.nixlore.dev>
References: <308700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308700#pullrequestreview-2279641703
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must say, I don't like this change very much.

RFC42 encourages to use freeform modules, i.e. predefined options for type-checking and defaults in e.g. the manual.

Even worse, two pitfalls when configuring pgbouncer that were previously caught with assertions are now gone and people will find out at runtime.

All of taht can be added in an RFC42-compliant module, but for me, the current state makes the module worse than it was before.
