From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: implementation of RFC 0146 meta.categories
Date: Thu, 27 Aug 2026 20:51:27 +0000
Message-ID: <360727.c5445072991@nixpkgs.nixlore.dev>
In-Reply-To: <360727@nixpkgs.nixlore.dev>
References: <360727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360727#issuecomment-5445072991
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Enforce "no custom categories" at build time. That is, every entry in `meta.categories` must be in the concatenation of all `lib.categories.*.*` values.
> 
> I believe we want that enforced at eval time.
> 
> In fact, since `meta` isn't passed to the builder, I don't think it _can_ be enforced at build time.

Sorry, yes, I meant eval time. Updated
