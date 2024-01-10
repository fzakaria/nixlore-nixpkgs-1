From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] wamr: 1.2.3 -> 1.3.0
Date: Wed, 10 Jan 2024 21:32:44 +0000
Message-ID: <274072.r1814222266@nixpkgs.nixlore.dev>
In-Reply-To: <274072@nixpkgs.nixlore.dev>
References: <274072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274072#pullrequestreview-1814222266
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Should be fine. Outside of security fix there is a bunch of bugfixes we should probably have anyway.

I ran `iwasm` with some modules I usually run with `wasmtime`, everything looks good.

Result of `nixpkgs-review pr 274072` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- wamr

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
