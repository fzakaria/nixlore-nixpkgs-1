From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goocanvas: unbreak GCC 14, modernize
Date: Mon, 31 Mar 2025 00:08:02 +0000
Message-ID: <394462.c2764819945@nixpkgs.nixlore.dev>
In-Reply-To: <394462@nixpkgs.nixlore.dev>
References: <394462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394462#issuecomment-2764819945
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if it's worth reviving this package, but if you do, you could take the opportunity to fix the `perlPackages` as well.
If I add `env.NIX_CFLAGS_COMPILE = "-Wno-error=int-conversion";` to `pkgs/top-level/perl-packages.nix` line 11044, the Perl Packages build as well :)
