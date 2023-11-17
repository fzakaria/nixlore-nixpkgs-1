From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-10-26
Date: Fri, 17 Nov 2023 08:23:10 +0000
Message-ID: <263535.c1815925155@nixpkgs.nixlore.dev>
In-Reply-To: <263535@nixpkgs.nixlore.dev>
References: <263535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263535#issuecomment-1815925155
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I forgot to check. `nixpkgs-unstable` will apparently get blocked by darwin's stdenv bootstrap tools

https://github.com/NixOS/nixpkgs/pull/241692#issuecomment-1801171586

Apparently this ball ~might be~ **was** in my court.  I have approved:

- https://github.com/NixOS/nixpkgs/pull/267058

I will merge it as soon as CI passes (or somebody else can if they notice it first).  That should hopefully get the Darwin `stdenvBootstrapTools` to build.  Nothing depends on them (the dependencies are on the pinned hash, which is not being changed) -- so the channel should advance quite quickly after the PR merges.
