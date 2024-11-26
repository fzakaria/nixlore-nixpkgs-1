From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: fix build for musl
Date: Tue, 26 Nov 2024 19:33:30 +0000
Message-ID: <359372.c2501765881@nixpkgs.nixlore.dev>
In-Reply-To: <359372@nixpkgs.nixlore.dev>
References: <359372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359372#issuecomment-2501765881
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should add a comment that these are not just for Musl? (Not that we should be deleting Musl patches necessarily either. And I guess these will probably make their way upstream anyway?)

Strangely Arch doesn’t seem to patch for this. I guess it didn’t get rebuilt for GCC 14 yet.

Edit: Oh, I guess what you’re saying is that the implicit function declarations are only present when using Musl?
