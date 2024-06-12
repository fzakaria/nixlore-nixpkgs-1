From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: 1.2.1 -> 1.2.3
Date: Wed, 12 Jun 2024 15:50:22 +0000
Message-ID: <317121.c2163385723@nixpkgs.nixlore.dev>
In-Reply-To: <317121@nixpkgs.nixlore.dev>
References: <317121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317121#issuecomment-2163385723
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's nothing to change here. The hydra build was re-run and it took 27 minutes. <https://hydra.nixos.org/build/262381433#tabs-summary>

I also spoke with @Underknowledge and they were trying to build kanidm on a system with 8GB of memory, which likely isn't enough for this package.
