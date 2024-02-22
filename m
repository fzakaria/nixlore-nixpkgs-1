From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpd-nftables: add options for table name
Date: Thu, 22 Feb 2024 21:47:19 +0000
Message-ID: <285816.c1960372538@nixpkgs.nixlore.dev>
In-Reply-To: <285816@nixpkgs.nixlore.dev>
References: <285816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285816#issuecomment-1960372538
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This chain is explicitly unused at the moment, see here: https://github.com/chayleaf/nixpkgs/blob/7bfaf94b1ee4ce08c8d7c8773122e7ae26a084d0/nixos/modules/services/networking/miniupnpd.nix#L81

Is there a reason `ct status dnat accept` doesn't work for you? In that case, `appendConfig` should do the trick for you, as new options in the config file override previously set options.
