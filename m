From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] haskellPackages: Stackage 23.17 -> 23.19
Date: Thu, 01 May 2025 20:04:16 +0000
Message-ID: <401105.c2845648539@nixpkgs.nixlore.dev>
In-Reply-To: <401105@nixpkgs.nixlore.dev>
References: <401105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401105#issuecomment-2845648539
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wondering if it's worth fixing `quic` and friends. Does anything use that? Needs `tls >= 2.1` which is going to be a big pain before Stackage LTS 24 probably. Downgrading it also doesn't quite feel right as there are a lot of bug fixes in each release…
