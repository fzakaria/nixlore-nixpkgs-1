From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagemagick: include configure.xml (#353169)
Date: Sat, 02 Nov 2024 21:14:04 +0000
Message-ID: <353197.c2453137716@nixpkgs.nixlore.dev>
In-Reply-To: <353197@nixpkgs.nixlore.dev>
References: <353197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353197#issuecomment-2453137716
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think even if those FHS paths are replaced with their Nix equivalents, this is still a bad idea because it would establish a dependency from the `out` output on inputs' header files and such. `imagemagick` has a separate `dev` output for those dependencies.
