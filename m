From: "lukaslihotzki" <lukaslihotzki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad: 7.0.10 -> 8.0.1
Date: Wed, 20 Mar 2024 17:04:42 +0000
Message-ID: <291134.c2010079097@nixpkgs.nixlore.dev>
In-Reply-To: <291134@nixpkgs.nixlore.dev>
References: <291134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291134#issuecomment-2010079097
X-GitHub-Login: lukaslihotzki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `qa_cli` test fails because of some image differences and because the items in the orcadpcb2 output are unexpectedly reordered. So, the item ordering of orcadpcb2 (which is determined by an rtree) seems to be architecture-specific. I don't know if this is a bug in rtree or if the test is too strict, but this test fail should be harmless otherwise. I haven't looked at the image differences yet.
