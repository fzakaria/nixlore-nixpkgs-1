From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segfault in Cabal on x86_64-darwin
Date: Tue, 12 Dec 2023 23:19:44 +0000
Message-ID: <269478.c1852978526@nixpkgs.nixlore.dev>
In-Reply-To: <269478@nixpkgs.nixlore.dev>
References: <269478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269478#issuecomment-1852978526
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How reproducible is this issue? Setup is kind of crash prone under memory pressure on e.g. aarch64, so I'm not surprised this happens on x86_64-darwin as well in principle.
