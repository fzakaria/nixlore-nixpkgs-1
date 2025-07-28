From: "anders130" <anders130@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMDGPU: Weired performance/hanging problem (0.5fps on desktop) since nixos-unstable 1816249
Date: Mon, 28 Jul 2025 21:04:15 +0000
Message-ID: <418454.c3129885930@nixpkgs.nixlore.dev>
In-Reply-To: <418454@nixpkgs.nixlore.dev>
References: <418454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418454#issuecomment-3129885930
X-GitHub-Login: anders130
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a quick update: I ended up switching to the LTS kernel (6.12) as a temporary workaround since 6.14 is now EOL and 6.15 still has the laggy Plymouth animations.
Still very interested in seeing this fixed in newer kernels, so I’m happy to help test or provide logs if needed.
