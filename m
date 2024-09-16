From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] package overrides using a mini module system
Date: Mon, 16 Sep 2024 11:20:33 +0000
Message-ID: <312432.c2352641467@nixpkgs.nixlore.dev>
In-Reply-To: <312432@nixpkgs.nixlore.dev>
References: <312432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312432#issuecomment-2352641467
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steam does this for instance:

https://github.com/NixOS/nixpkgs/blob/8c9630d265fa4665bd2ad86e39eadcb930470544/nixos/modules/programs/steam.nix#L45-L65

As you can see, it also needs to take great care of overriding in a composable manner but that's only necessary when composing values of arguments; composing top-level arguments themselves without "deeper" values is trivial.
