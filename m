From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Sourcing setup hook *default hook*` spam in writers/trivial builders
Date: Thu, 01 Aug 2024 05:09:57 +0000
Message-ID: <328229.c2262046179@nixpkgs.nixlore.dev>
In-Reply-To: <328229@nixpkgs.nixlore.dev>
References: <328229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328229#issuecomment-2262046179
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I propose we only enable this when `NIX_DEBUG` is set until a better solution is found.

This sounds weird to me. I'm expecting the frontend Nix handling the filtration, that's why we need `NIX_LOG_FD` for "more structural" logs instead of printing everything to stdout/stderr, yes? Also that, opt-in logs that requiring rebuilds to enable effectively means no logs in production at all.
