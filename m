From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pygame{,-ce}: migrate to sdl2-compat
Date: Sun, 18 May 2025 00:27:44 +0000
Message-ID: <407732.c2888660467@nixpkgs.nixlore.dev>
In-Reply-To: <407732@nixpkgs.nixlore.dev>
References: <407732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407732#issuecomment-2888660467
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems someone restarted the linked hydra build since it succeeds now. I've managed to build pygame-ce on both darwin architectures, but they are flaky, which is visible in https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.pygame-ce.x86_64-darwin
