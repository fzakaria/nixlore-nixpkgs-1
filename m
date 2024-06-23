From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruno: patch out giflib dependency, format
Date: Sun, 23 Jun 2024 15:47:07 +0000
Message-ID: <319759.c2185070941@nixpkgs.nixlore.dev>
In-Reply-To: <319759@nixpkgs.nixlore.dev>
References: <319759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319759#issuecomment-2185070941
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like it may not backport cleanly if it builds on another PR that wasn't backported but admittedly I've never paid much attention to how the backporting works. Also maybe that's no big deal and the backport PR just needs to be tweaked when a conflict occurs.

Yes, automatic backport will fail and a backport PR with #319938 and #319759 (and possibly other version bumps?) needs to be manually created.
