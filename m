From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: optional FIPS module support for openssl 3.x
Date: Wed, 19 Feb 2025 07:39:28 +0000
Message-ID: <324013.c2667754581@nixpkgs.nixlore.dev>
In-Reply-To: <324013@nixpkgs.nixlore.dev>
References: <324013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324013#issuecomment-2667754581
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe you could use [Overlays](https://nixos.wiki/wiki/Overlays) to accomplish that. I have no idea if that'd break things though.
