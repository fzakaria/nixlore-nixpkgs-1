From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python3Packages.pysdl2` on `*-darwin` (fixed upstream by `sdl2-compat`)
Date: Wed, 07 May 2025 16:20:40 +0000
Message-ID: <402811.c2859213276@nixpkgs.nixlore.dev>
In-Reply-To: <402811@nixpkgs.nixlore.dev>
References: <402811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402811#issuecomment-2859213276
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's also failing on Linux because of _different_ tests, but this is also fixed by #404228.
