From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pulsar-client: deduplicate derivation, update
Date: Wed, 28 May 2025 21:35:02 +0000
Message-ID: <411870.c2917671378@nixpkgs.nixlore.dev>
In-Reply-To: <411870@nixpkgs.nixlore.dev>
References: <411870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411870#issuecomment-2917671378
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

P.S. `open-webui` and `private-gpt` now build on aarch64-darwin with `NIXPKGS_ALLOW_BROKEN=1`. I don't see `broken =` or `badPlatform` in either of their sources, so hopefully Hydra catches on that they're good now.
