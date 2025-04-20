From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sdl3-image: add option to disable stb and modernize
Date: Sun, 20 Apr 2025 12:43:25 +0000
Message-ID: <400078.c2817153820@nixpkgs.nixlore.dev>
In-Reply-To: <400078@nixpkgs.nixlore.dev>
References: <400078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400078#issuecomment-2817153820
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree with the "more security" take here: `libpng` and `libjpeg` are notorious for having security issues themselves. `sdl3` and its "plugins" are surprisingly well-maintained upstream, and i'd *guess* any potential discovered vuln will be fixed quite quickly. I'd approve an option to do just that, but i'd agree with marcin it should not be the default.
