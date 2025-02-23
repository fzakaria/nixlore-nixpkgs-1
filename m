From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giada: 1.0.0 -> 1.1.1
Date: Sun, 23 Feb 2025 02:48:25 +0000
Message-ID: <384346.r2635391415@nixpkgs.nixlore.dev>
In-Reply-To: <384346@nixpkgs.nixlore.dev>
References: <384346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384346#pullrequestreview-2635391415
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All runs fine but I can't find in the change log for 1.1.1 any extra dependency on `expat`, `curl`, `webkitgtk_4_1` or `gtk3` and the build succeeds fine without them, runs without issue and the binary doesn't report any missing libraries when running ldd on it.

Any info available on these additions?
