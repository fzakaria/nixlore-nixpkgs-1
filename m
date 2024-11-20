From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package `nodePackages.rollup` failed to execute, NixOS 23.11
Date: Wed, 20 Nov 2024 14:05:53 +0000
Message-ID: <294183.c2488675561@nixpkgs.nixlore.dev>
In-Reply-To: <294183@nixpkgs.nixlore.dev>
References: <294183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294183#issuecomment-2488675561
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The easiest fix would be to tell node2nix to override rollup dependency using `@rollup/wasm-node`, but I have no idea how to do that.
