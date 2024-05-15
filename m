From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoconf-archive: Fix build on FreeBSD
Date: Wed, 15 May 2024 04:54:02 +0000
Message-ID: <311760.c2111581150@nixpkgs.nixlore.dev>
In-Reply-To: <311760@nixpkgs.nixlore.dev>
References: <311760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311760#issuecomment-2111581150
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I think we should target `master` where possible. We can merge `master` into `staging` at any time (last I checked).

2. What exactly is the reason for this? build-time conditional deps, or cross vs native divergence, feels rather peculiar to me.
