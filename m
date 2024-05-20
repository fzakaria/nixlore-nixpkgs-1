From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zelda64recomp: init at 1.2.2
Date: Mon, 20 May 2024 08:16:20 +0000
Message-ID: <313013.c2119919578@nixpkgs.nixlore.dev>
In-Reply-To: <313013@nixpkgs.nixlore.dev>
References: <313013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313013#issuecomment-2119919578
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to successfully build on the first try. Attempting to run (with `SDL_VIDEODRIVER` set to `x11`) gave a weird segfault that somehow happened within `amdvlk64.so`. I was able to get the port running in a manual build, so it shouldn't be a fundamental incompatibility or something specific to my machine.
