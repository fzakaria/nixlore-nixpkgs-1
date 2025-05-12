From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tauon: 7.9.0 -> 8.0.1
Date: Mon, 12 May 2025 23:09:30 +0000
Message-ID: <405753.c2874416683@nixpkgs.nixlore.dev>
In-Reply-To: <405753@nixpkgs.nixlore.dev>
References: <405753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405753#issuecomment-2874416683
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eventually it to work with `setupHook` instead of patching. Still feels kind of brittle but eh :shrug:.

At least tauon seems to be happy and in a `nix develop nixpkgs#tauon` shell importing `sdl3` and calling `sdl3.SDL_CreateWindow` works as expected. (with a warning about a mismatch in the minor version of libSDL3_ttf but it'll have to live with that)
