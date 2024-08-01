From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Sourcing setup hook *default hook*` spam in writers/trivial builders
Date: Thu, 01 Aug 2024 05:47:15 +0000
Message-ID: <328229.c2262090997@nixpkgs.nixlore.dev>
In-Reply-To: <328229@nixpkgs.nixlore.dev>
References: <328229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328229#issuecomment-2262090997
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm expecting the frontend Nix handling the filtration, that's why we need `NIX_LOG_FD` for "more structural" logs instead of printing everything to stdout/stderr

That would be an example for a "better solution". I'm all for such a better solution but a lot of time will pass until it's usable, time in which every user is spammed with 100s of useless log lines, burying actual issues and causing confusion.

> Also that, opt-in logs that requiring rebuilds to enable effectively means no logs in production at all.

That represents the previous status quo and my proposal is indeed to regress to that previous status quo.

I don't really see what's "weird" about that.
