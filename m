From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: expose stage0 vmr derivations
Date: Sat, 07 Sep 2024 03:37:31 +0000
Message-ID: <326815.c2335024404@nixpkgs.nixlore.dev>
In-Reply-To: <326815@nixpkgs.nixlore.dev>
References: <326815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326815#issuecomment-2335024404
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> `checkPhase` runs in the build environment for vmr, and the tests I'm thinking about are in other derivations like `.sdk.tests`.

I see, fair enough then, I don't really see any problem with exposing stage0 as long as it doesn't show up in `search.nixos.org`.
