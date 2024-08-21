From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tauon: 7.8.0 -> 7.8.1
Date: Wed, 21 Aug 2024 11:39:41 +0000
Message-ID: <334950.c2301842588@nixpkgs.nixlore.dev>
In-Reply-To: <334950@nixpkgs.nixlore.dev>
References: <334950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334950#issuecomment-2301842588
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fixes can be sent to master right away as a separate PR from the other changes. I'd argue that the jxl fix and unused dependencies can be bundled with those as well.

The pipewire backend should wait until there is an upstream release tag. I don't have strong feelings one way or the other regarding discord rpc, but changing that should probably wait for the next release too.
