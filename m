From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.orjson: turn into wrapper around meteorjson
Date: Fri, 11 Dec 2026 01:34:08 +0000
Message-ID: <600461.c7606623517@nixpkgs.nixlore.dev>
In-Reply-To: <600461@nixpkgs.nixlore.dev>
References: <600461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600461#issuecomment-7606623517
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211013408.rtxfJt58JRo0G360kFiiwQI4Wkgsfx_M3pVPKCOZ64E@z>

> Because this is a temporary fork (only maintained for 6 months), why not just override the orjson `src`? Otherwise we're introducing a package into nixpkgs which won't survive into 27.05.

I agree, we might even just manually fetch patch it into upstream.
