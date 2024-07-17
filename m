From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddns-updater: Add module and update script
Date: Wed, 17 Jul 2024 20:26:57 +0000
Message-ID: <304624.r2183971472@nixpkgs.nixlore.dev>
In-Reply-To: <304624@nixpkgs.nixlore.dev>
References: <304624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304624#pullrequestreview-2183971472
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff LGTM, thanks for your hard work! And a final nitpick: could you link the nixos test into the package like in https://github.com/NixOS/nixpkgs/blob/34bd4321d43b88fea95642c287773db0d9f494e5/pkgs/applications/radio/cloudlog/default.nix#L32, this would allow ofborg to automatically pick it up.
