From: "nadiaholmquist" <nadiaholmquist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl2-compat: 2.30.52 -> 2.32.52
Date: Thu, 06 Mar 2025 23:27:41 +0000
Message-ID: <386759.c2705163952@nixpkgs.nixlore.dev>
In-Reply-To: <386759@nixpkgs.nixlore.dev>
References: <386759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386759#issuecomment-2705163952
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce that, though I'm trying it on aarch64-darwin building the x86_64-darwin package.

Perhaps [this bit](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/sd/sdl3/package.nix#L76) in the SDL3 package is relevant?
