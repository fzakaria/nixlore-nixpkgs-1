From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freecad-wayland: The FEM module is built without NETGEN support. Meshing will not work!!!
Date: Fri, 04 Apr 2025 12:34:28 +0000
Message-ID: <382847.c2778602516@nixpkgs.nixlore.dev>
In-Reply-To: <382847@nixpkgs.nixlore.dev>
References: <382847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382847#issuecomment-2778602516
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is also what causes the Mesh workbench to be unable to select the Netgen tab.

I doubt I'll have time to submit a tested PR for this today, but I think this is all that's needed: https://github.com/NixOS/nixpkgs/compare/nixos-unstable...dyfrgi:nixpkgs:patch-1. Might also need to add netgen to buildInputs, I'm not sure.
