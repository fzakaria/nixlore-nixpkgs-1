From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manticore: drop
Date: Sat, 17 May 2025 20:03:41 +0000
Message-ID: <408107.r2848386181@nixpkgs.nixlore.dev>
In-Reply-To: <408107@nixpkgs.nixlore.dev>
References: <408107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408107#pullrequestreview-2848386181
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This has a module that would need to be dropped too.
For ZHF, we can't drop full modules anymore - meaning this would need a mark broken on 25.05

Edit: nvm somehow the `manticore` module is attached to the `manticoresearch` package, not `manticore` package
