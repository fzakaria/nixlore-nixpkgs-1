From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.knot: test zone transfer over quic
Date: Wed, 06 Mar 2024 18:37:20 +0000
Message-ID: <293821.c1981543848@nixpkgs.nixlore.dev>
In-Reply-To: <293821@nixpkgs.nixlore.dev>
References: <293821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293821#issuecomment-1981543848
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wondering if we should AXFR over QUIC in addition to plain AXFR. Would require setting up ns3, which shouldn't be too difficult.

Or we just add the same remote twice, one w/o quic? Dunno if it works.
