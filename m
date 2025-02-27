From: "aorith" <aorith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: silverbullet crashes after restarting the service
Date: Thu, 27 Feb 2025 17:47:47 +0000
Message-ID: <354003.c2688679763@nixpkgs.nixlore.dev>
In-Reply-To: <354003@nixpkgs.nixlore.dev>
References: <354003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354003#issuecomment-2688679763
X-GitHub-Login: aorith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been a bit disconnected but AFAIK nixpkgs doesn't have a deno2 builder yet (https://github.com/NixOS/nixpkgs/pull/326003), with a builder and a small change in upstream it could be packaged again properly.

For the moment, I'm overriding the version manually plus some required fixes in the `serviceConfig` : https://github.com/aorith/nixconf/blob/3b1d3d174499b3b5422fc3a10cc09b11fb79ae2d/hosts/arcadia/silverbullet.nix
