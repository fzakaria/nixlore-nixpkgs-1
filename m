From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbcl: 2.4.10 -> 2.4.11
Date: Sun, 08 Dec 2024 20:28:43 +0000
Message-ID: <360320.c2526365767@nixpkgs.nixlore.dev>
In-Reply-To: <360320@nixpkgs.nixlore.dev>
References: <360320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360320#issuecomment-2526365767
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding StumpWM, It's an opportunity to move it out to a separate package. This way we could re-use upstream's Makefile build system and make a step in the direction of only keeping CL _libraries_ in `${lisp}.pkgs` sets. What do you think of such a change? [[patch]](https://github.com/uthar/nixpkgs/commit/8e0db3b847a685b6b331f5003a43a9710f6e76c3)

`nix-build https://github.com/uthar/nixpkgs/archive/8e0db3b847a685b6b331f5003a43a9710f6e76c3.tar.gz -A stumpwm`
