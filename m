From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luanti: null context when constructing CivetServer
Date: Sat, 19 Apr 2025 14:37:11 +0000
Message-ID: <383670.c2816731991@nixpkgs.nixlore.dev>
In-Reply-To: <383670@nixpkgs.nixlore.dev>
References: <383670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383670#issuecomment-2816731991
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting this problem as well. Made harder by the fact that I cant change the minetest package it uses. (I'm thinking it should be a norm for nix service definitions to allow defining several of the same service, Already with nginx it was a bummer not being able to define multiple nginx services with the nixOS module)
