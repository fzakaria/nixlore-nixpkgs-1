From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: support Muse Sounds
Date: Mon, 16 Sep 2024 14:15:00 +0000
Message-ID: <342291.c2353051797@nixpkgs.nixlore.dev>
In-Reply-To: <342291@nixpkgs.nixlore.dev>
References: <342291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342291#issuecomment-2353051797
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, I've built and run the package (on NixOS x86_64-linux). Muse Sounds is enabled, both on the first instance and the subsequent instances opened via `File > New` / `File > Open Recent`. I haven't tested `File > Open` because #342089 not being merged here. Also none of the panels that dock appear when I try to toggle it (like Timeline, Mixer, etc) but this seems unrelated also since it also happens with nixpkgs's 4.4.1.

Thanks for your test. That's a sufficient approval. PR link fix: you meant https://github.com/NixOS/nixpkgs/pull/342316 .
