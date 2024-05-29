From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix linking against libc++ with lld
Date: Wed, 29 May 2024 18:54:38 +0000
Message-ID: <315251.c2138063441@nixpkgs.nixlore.dev>
In-Reply-To: <315251@nixpkgs.nixlore.dev>
References: <315251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315251#issuecomment-2138063441
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg eval

It looks like ofborg eval compared against `master` as base branch instead of `staging` and miscalculated (this also seems to be the reason for code-owner pings)
