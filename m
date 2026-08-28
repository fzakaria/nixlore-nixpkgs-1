From: "tr3foil" <tr3foil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: implementation of RFC 0146 meta.categories
Date: Fri, 28 Aug 2026 00:56:04 +0000
Message-ID: <360727.c5447029212@nixpkgs.nixlore.dev>
In-Reply-To: <360727@nixpkgs.nixlore.dev>
References: <360727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360727#issuecomment-5447029212
X-GitHub-Login: tr3foil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I believe we want that enforced at eval time.
> 
> For eval performance for users, we should only do this in CI, and gate on config.checkMeta.

I believe that `checkMeta` is already only run in ci, so no need to gate out categories specifically. If I'm wrong please correct me.
