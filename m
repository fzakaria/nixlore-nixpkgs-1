From: "ik-nz" <ik-nz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma,prisma-engines: 6.3.0 -> 6.5.0
Date: Tue, 15 Apr 2025 10:29:37 +0000
Message-ID: <398270.c2804592171@nixpkgs.nixlore.dev>
In-Reply-To: <398270@nixpkgs.nixlore.dev>
References: <398270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398270#issuecomment-2804592171
X-GitHub-Login: ik-nz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! Is there any reason you didn't update it all the way to 6.6.0?

My pleasure.

I tried, and hit an error I didn't want to get stuck on. One of the Rust deps of -engines@6.6.0 uses a language feature not stabilized until 1.86, which is forthcoming ATTOW.

It seems like that will resolve on its own, so I'll have another go at 6.6.0 before long, but in another PR.
