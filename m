From: "lxsymington" <lxsymington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtsls: init at 0.2.3
Date: Thu, 10 Oct 2024 14:47:22 +0000
Message-ID: <319501.c2405323140@nixpkgs.nixlore.dev>
In-Reply-To: <319501@nixpkgs.nixlore.dev>
References: <319501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319501#issuecomment-2405323140
X-GitHub-Login: lxsymington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `vtsls` is under a monorepo which in the [javascript-section for pnpm](https://github.com/NixOS/nixpkgs/blob/ebc8e4d6d449f84364fa8399f9478fc924ec359b/doc/languages-frameworks/javascript.section.md#dealing-with-sourceroot-javascript-pnpm-sourceroot) it says that it's "[...] hard or impossible to produce a binary from such projects [...]", of which I couldn't myself get it to work, only through this method.

@wizardlink It looks as if this merged PR https://github.com/NixOS/nixpkgs/pull/323493 may address that? Again apologies if I'm being unhelpful!
