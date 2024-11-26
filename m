From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msgpack-cxx: 6.1.1 -> 7.0.0
Date: Tue, 26 Nov 2024 17:17:07 +0000
Message-ID: <353400.c2501508937@nixpkgs.nixlore.dev>
In-Reply-To: <353400@nixpkgs.nixlore.dev>
References: <353400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353400#issuecomment-2501508937
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a little more investigation I guess we run a subset of tests that don’t require doctest, maybe? Not clear to me if we still run a substantial number of tests; if we do then it’s probably okay. (I was testing builds on `staging`, where FoundationDB is currently broken for unrelated reasons, so I haven’t gotten around to testing this yet.)

Should still probably work out if the package has a future though.
