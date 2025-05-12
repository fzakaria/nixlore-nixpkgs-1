From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.diagrams: missing png images
Date: Mon, 12 May 2025 18:21:36 +0000
Message-ID: <406527.c2873553251@nixpkgs.nixlore.dev>
In-Reply-To: <406527@nixpkgs.nixlore.dev>
References: <406527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406527#issuecomment-2873553251
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How much space do the 2000 PNGs take up? Hydra has an output limit that will cause the build to fail if the final package exceeds it.
