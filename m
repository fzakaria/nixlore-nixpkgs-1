From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msgpack-cxx: 6.1.1 -> 7.0.0
Date: Mon, 25 Nov 2024 21:40:32 +0000
Message-ID: <353400.c2499091628@nixpkgs.nixlore.dev>
In-Reply-To: <353400@nixpkgs.nixlore.dev>
References: <353400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353400#issuecomment-2499091628
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Are we sure loosening the FoundationDB bound is safe? It looks like 6.x postdates the original 2022 serialization change by a fair amount. Though since it’s just special‐casing the representation of certain floats I guess it should be handled fine.
