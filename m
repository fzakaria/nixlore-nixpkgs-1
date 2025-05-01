From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] haskellPackages: Stackage 23.17 -> 23.19
Date: Thu, 01 May 2025 20:15:55 +0000
Message-ID: <401105.c2845678389@nixpkgs.nixlore.dev>
In-Reply-To: <401105@nixpkgs.nixlore.dev>
References: <401105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401105#issuecomment-2845678389
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wondering if it's worth fixing `quic` and friends. Does anything use that? Needs `tls >= 2.1` which is going to be a big pain before Stackage LTS 24 probably. Downgrading it also doesn't quite feel right as there are a lot of bug fixes in each release…

I asked myself the same question already. We would need to downgrade to quic-2.7 it seems - and the latest is quic 2.11. I'd say if somebody needs it in the meantime, they could explicitly opt-in to downgrading with an override instead. So let's mark it as broken?
