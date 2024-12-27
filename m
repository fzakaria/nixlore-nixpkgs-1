From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: treewide: use new cargo fetcher
Date: Fri, 27 Dec 2024 16:38:49 +0000
Message-ID: <357257.c2563859564@nixpkgs.nixlore.dev>
In-Reply-To: <357257@nixpkgs.nixlore.dev>
References: <357257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357257#issuecomment-2563859564
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the one large lockfile approach would be desirable whether we have the cargo fetcher or not.

Agreed, of course, but I’m biased, and I don’t want to block incremental improvements on my moonshot :) (Though these days I refer to it as *separate crate packaging* rather than *one big lock file* since we wouldn’t actually have or want one gigantic `Cargo.lock` file.)
