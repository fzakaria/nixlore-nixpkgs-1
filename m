From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hedgedoc: fix executing any of the management clis
Date: Tue, 19 Mar 2024 11:03:53 +0000
Message-ID: <283501.c2006859404@nixpkgs.nixlore.dev>
In-Reply-To: <283501@nixpkgs.nixlore.dev>
References: <283501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283501#issuecomment-2006859404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We only know about `CMD_CONFIG_FILE` at https://github.com/NixOS/nixpkgs/blob/721901cf20e147ebba7873e399f1b3f9f87a4dee/nixos/modules/services/web-apps/hedgedoc.nix#L275 so I ma not sure how to fix that yet but I would like to delay that to at least be able to run the clis with the env set.
