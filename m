From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add data dir config for meilisearch
Date: Mon, 30 Dec 2024 00:38:20 +0000
Message-ID: <369216.c2564889156@nixpkgs.nixlore.dev>
In-Reply-To: <369216@nixpkgs.nixlore.dev>
References: <369216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369216#issuecomment-2564889156
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a nixpkgs specific formatter, its a package. It should be in the contrib docs. I would link to it but im on mobile.
Also, i think having datadir default to null is adding a bit of logic for not much gain.
Changing yhe default to be var lib meillisearch and then having the tmprule to be unconditional simplifies quite a bit.
