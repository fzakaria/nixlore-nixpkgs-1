From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale-auth: fix enable option description
Date: Mon, 03 Jun 2024 11:21:12 +0000
Message-ID: <316732.c2144942143@nixpkgs.nixlore.dev>
In-Reply-To: <316732@nixpkgs.nixlore.dev>
References: <316732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316732#issuecomment-2144942143
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Removing the duplicate "Enable" is useful, but if we do so here, why not tree-wide? A simple, naive `rg -i 'mkEnableOption "enable'` in a nixpkgs master checkout implies that this isn't the only package making that particular mistake.

good idea :) #316879
