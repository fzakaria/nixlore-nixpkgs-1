From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] unbound: support DNS over QUIC (RFC 9250)
Date: Wed, 18 Jun 2025 18:36:31 +0000
Message-ID: <417917.c2985328761@nixpkgs.nixlore.dev>
In-Reply-To: <417917@nixpkgs.nixlore.dev>
References: <417917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417917#issuecomment-2985328761
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this currently fails to build with modern versions of ngtcp2, it might make sense to mark this as draft until there is an upstream commit to fetch to make it work. You can of course write such a patch yourself, though those should then also be upstreamed eventually.
