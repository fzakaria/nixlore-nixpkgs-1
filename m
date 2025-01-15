From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] envoy: 1.32.3 -> 1.33.0
Date: Wed, 15 Jan 2025 15:44:15 +0000
Message-ID: <374003.c2593270499@nixpkgs.nixlore.dev>
In-Reply-To: <374003@nixpkgs.nixlore.dev>
References: <374003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374003#issuecomment-2593270499
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Odd. FWIW I am attempting the build on staging-next, but that shouldn't matter.
> 
> The full log: https://paste.fliegendewurst.eu/xpINnd.log .. not very helpful here though.

The store path you are building is different: 

/nix/store/0cvjgdhyq45w3giwzxi196l6r4lvqd0i-envoy-1.33.0-deps.tar.gz.drv (mine) vs
/nix/store/49lyx8nwa04snrj9li4nr5hxbzwyjbhb-envoy-1.33.0-deps.tar.gz.drv (yours)

so building from staging-next makes a difference (which isn't a big surprise given how much compilation we do in the deps step). But I don't know how to fix this, given it's a FOD that we are building.
