From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] pkgs/top-level/release-outpaths-parallel.nix 5x faster eval checks
Date: Sun, 03 Dec 2023 13:06:22 +0000
Message-ID: <269403.c1837475465@nixpkgs.nixlore.dev>
In-Reply-To: <269403@nixpkgs.nixlore.dev>
References: <269403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269403#issuecomment-1837475465
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't agree that all tooling that we use in nixpkgs also has to be part of nixpkgs. This repository is already too big and we have issues tracking pull requests properly. Many of these tools also have their own, smaller CI setup that maybe even test multiple version of nixpkgs. Monorepos don't work well beyond a certain scale for opensource projects because opensource communities don't have the resources to re-invent all their tooling to scale to large repositories.
