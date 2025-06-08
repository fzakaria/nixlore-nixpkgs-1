From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SDL2_classic{,_ttf,_image,_mixer}: drop
Date: Sun, 08 Jun 2025 02:04:27 +0000
Message-ID: <409013.c2953413704@nixpkgs.nixlore.dev>
In-Reply-To: <409013@nixpkgs.nixlore.dev>
References: <409013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409013#issuecomment-2953413704
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We may have too eager to drop SDL2_classic to reduce the maintenance burden of the newly founded SDL team. However the decision to drop SDL2_classic was informed by how combining sdl2-compat dependencies with SDL2_classic dependencies caused memory issues that where difficult to debug. We even reported one such issue upstream before we realized what the cause was.
The great thing with nix however is that if you need to test between SDL2_classic vs sdl2-compat then old versions of nixpkgs are still perfectly fine to use.
