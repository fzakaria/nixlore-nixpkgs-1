From: "rkunschke" <rkunschke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bottles-unwrapped: 51.17 -> 51.21
Date: Fri, 16 May 2025 09:58:49 +0000
Message-ID: <403938.c2886253916@nixpkgs.nixlore.dev>
In-Reply-To: <403938@nixpkgs.nixlore.dev>
References: <403938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403938#issuecomment-2886253916
X-GitHub-Login: rkunschke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Libadwaita was upgraded in that PR: [https://github.com/NixOS/nixpkgs/pull/386514](https://github.com/NixOS/nixpkgs/pull/386514)
It's build is queued in the latest hydra build for now [https://hydra.nixos.org/build/297164540](https://hydra.nixos.org/build/297164540)
The same is true for gtk4 [https://hydra.nixos.org/build/297141545](https://hydra.nixos.org/build/297141545)

I guess working on that might be unblocked now :) (or after a successful build of unstable)
