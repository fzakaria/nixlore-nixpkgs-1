From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p is broken when using nixpkgs.lib.nixosSystem
Date: Sun, 09 Jun 2024 18:42:44 +0000
Message-ID: <318300.c2156733985@nixpkgs.nixlore.dev>
In-Reply-To: <318300@nixpkgs.nixlore.dev>
References: <318300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318300#issuecomment-2156733985
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That PR is only supposed to apply when using a flake-based NixOS configuration, and `nixpkgs.lib.nixosSystem` is only defined in Nixpkgs' flake in the first place, so I am a little confused on how this could even come up.
