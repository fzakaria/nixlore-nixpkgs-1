From: "lomenzel" <lomenzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luanti: null context when constructing CivetServer
Date: Sun, 20 Apr 2025 11:16:07 +0000
Message-ID: <383670.c2817121119@nixpkgs.nixlore.dev>
In-Reply-To: <383670@nixpkgs.nixlore.dev>
References: <383670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383670#issuecomment-2817121119
X-GitHub-Login: lomenzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know if it helps, but I made a flake that allows multiple luanti servers. https://github.com/lomenzel/nix-luanti
. It's far from perfect but it covers my use case. As I am not very experienced in nix especially the nixpkgs repo it most likely is not directly upstramable but you might take inspiration from that or give me feedback how to make it in a way that it can be included in nixpkgs
