From: "kaesaecracker" <kaesaecracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/misc/nixpkgs add setting nixpkgs.config.allowUnfreePackages = ["list" "of" "packages"]
Date: Thu, 11 Sep 2025 19:10:58 +0000
Message-ID: <396595.c3282307084@nixpkgs.nixlore.dev>
In-Reply-To: <396595@nixpkgs.nixlore.dev>
References: <396595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396595#issuecomment-3282307084
X-GitHub-Login: kaesaecracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been using this approach in my personal [NixOS configuration](https://git.berlin.ccc.de/vinzenz/nixos-configuration/src/branch/main/modules/nixpkgs.nix#L11) for two years now. Less than half a year after starting to use Nix, I found a [comment to an issue](https://github.com/NixOS/nixpkgs/issues/197325#issuecomment-1579420085) and added the predicate to my configuration. It is really convenient to be able to specify different allowed unfree packages based on enabled roles of the system.

Personally I would be fine if you can either specify a predicate xor specify package names. If both are allowed, I would expect them to be or'ed.
