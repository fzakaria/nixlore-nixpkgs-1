From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Sourcing setup hook *default hook*` spam in writers/trivial builders
Date: Mon, 12 Aug 2024 16:23:36 +0000
Message-ID: <328229.c2284429222@nixpkgs.nixlore.dev>
In-Reply-To: <328229@nixpkgs.nixlore.dev>
References: <328229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328229#issuecomment-2284429222
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When #331560 lands in master (it's part of [the current staging-next PR](https://github.com/NixOS/nixpkgs/pull/332764)) there will be no more hook logging unless [you opt in to $NIX_DEBUG](https://github.com/NixOS/nixpkgs/pull/331794) at 4 or greater.

I'm closing this issue as a result.
