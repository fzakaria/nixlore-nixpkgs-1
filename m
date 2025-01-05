From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_22: fix build with libuv 1.48.0
Date: Sun, 05 Jan 2025 22:41:13 +0000
Message-ID: <371201.c2571775000@nixpkgs.nixlore.dev>
In-Reply-To: <371201@nixpkgs.nixlore.dev>
References: <371201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371201#issuecomment-2571775000
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is that it’s more Rosetta 2 weirdness, but it’s strange that it would only be happening on 24.11 (`libuv` related?), and a little unfortunate that we’ve traded one mysterious `x86_64-darwin` test failure for two. But maybe it won’t happen on Hydra, and at least it’s not the default version…
