From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] package overrides using a mini module system
Date: Sun, 15 Sep 2024 16:55:11 +0000
Message-ID: <312432.c2351676375@nixpkgs.nixlore.dev>
In-Reply-To: <312432@nixpkgs.nixlore.dev>
References: <312432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312432#issuecomment-2351676375
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This already works for NixOS, I don't see why it wouldn't work here aswell.

I tried it and it's trivial: `pkgs.nixosOptionsDoc { inherit (ffmpeg.eval) options; }`

What I noticed is that it puts a literal `‹name›` where the submodule's name should be in sentences like `The dependencies required to enable ‹name› support.`. Not sure what's going on there.
