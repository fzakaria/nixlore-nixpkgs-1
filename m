From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages_12: 12.4 -> 12.8
Date: Tue, 04 Mar 2025 15:33:07 +0000
Message-ID: <386983.c2698041255@nixpkgs.nixlore.dev>
In-Reply-To: <386983@nixpkgs.nixlore.dev>
References: <386983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386983#issuecomment-2698041255
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally (sorry, still waking up) I’d recommend basing your PR against master instead of staging. Since CUDA is unfree and Hydra doesn’t build unfree, there are zero rebuilds (unless you change something unrelated).

Doing that should give you a much better idea of breakages since lots of things on staging can be broken, preventing you from seeing build failures which would have happened in later packages.
