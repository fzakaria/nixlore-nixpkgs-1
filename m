From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] security-wrapper: Fix dependencies
Date: Sun, 15 Sep 2024 21:54:31 +0000
Message-ID: <338432.c2351804326@nixpkgs.nixlore.dev>
In-Reply-To: <338432@nixpkgs.nixlore.dev>
References: <338432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338432#issuecomment-2351804326
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You are aware we don't need to hot patch this, right? There's no time pressure to fix this in nixpkgs by yesterday.

I think there is a misunderstanding here. This wouldn't be a hot patch but the proper solution to fix the propagation issue and reduce the runtime closure
