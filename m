From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.tests.modules: create nix-unit test scaffolding
Date: Thu, 13 Feb 2025 13:38:27 +0000
Message-ID: <381342.c2656629248@nixpkgs.nixlore.dev>
In-Reply-To: <381342@nixpkgs.nixlore.dev>
References: <381342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381342#issuecomment-2656629248
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil looking at the bigger picture, don't we want to use this infrastructure for all of lib's unit tests?
I also doubt that the minimum version shouldn't apply to NixOS, which uses the module system.
I guess it may be possible as a user to wiggle out of such a situation by first updating the nix client, with `nix-shell -p`, but this would be annoying and not at all obvious to users, even if they are few on 2.3.

Relatedly, we should certainly add the NixOS-stable default version as well. I believe that might currently coincide with `nix`, so we might be ok on that for now.
