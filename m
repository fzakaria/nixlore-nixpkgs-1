From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv4: protobuf_21 -> protobuf
Date: Thu, 03 Jul 2025 15:57:59 +0000
Message-ID: <419335.c3032794355@nixpkgs.nixlore.dev>
In-Reply-To: <419335@nixpkgs.nixlore.dev>
References: <419335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419335#issuecomment-3032794355
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Imo, apart from a successful build, a check that upstream supports it and some testing.

I'm currently running the passthru tests to check for breakage.

EDIT: Added the results of running the tests above.

> Relevant thread (where we decided not to bump protobuf), which in summary was "bumping CXX is risky, let's not do it now": https://github.com/NixOS/nixpkgs/pull/375774#discussion_r1983803398

I saw that -- I'm not sure what's risky beyond the possibility of link-time failures (which would cause build failures, not runtime failures).

@SuperSandro2000 any ideas on what to look for specifically in terms of breakages typically caused by bumping the language standard with which a package builds? The only thing I could think of as having caused issues previously was the C++ ABI.
