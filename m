From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.polars: 0.20.15 -> 1.5.0
Date: Fri, 09 Aug 2024 12:41:46 +0000
Message-ID: <329226.c2277858540@nixpkgs.nixlore.dev>
In-Reply-To: <329226@nixpkgs.nixlore.dev>
References: <329226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329226#issuecomment-2277858540
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks like there are differences between how dependencies get resolved when using the vendor flag and when compiling locally. Its probably some error in their cargo files that is not picked up because they dont use vendoring to compile their stuff.
> 
> We should probably report it upstream, and signify that we use cargo vendor and that the discrepency is probably something in the cargo files.

Opened an issue here: https://github.com/pola-rs/polars/issues/18117

don't hesitate to add more details if I missed something!
