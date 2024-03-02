From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vaultwarden: add more systemd service hardening; move state dir in 24.05
Date: Sat, 02 Mar 2024 21:33:10 +0000
Message-ID: <292485.c1974914917@nixpkgs.nixlore.dev>
In-Reply-To: <292485@nixpkgs.nixlore.dev>
References: <292485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292485#issuecomment-1974914917
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please drop the reformatting. Also the lib.mdDoc changes while technically no longer needed, will be eventually be removed by a treewide change and only add noise to the PR and cause conflicts with other PRs open.

1. Will do
2. Yeah am now aware from another comment on a different PR, I had asked around about why there was seemingly no plan to treewide remove `lib.mdDoc` before hand so had just thrown it in if i was making a pr for something else.  any suggestions on how i can better keep up with the plans for things like this? Will also remove this, thanks.
