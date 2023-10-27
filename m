From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] catboost: adding option to build R library
Date: Fri, 27 Oct 2023 16:44:11 +0000
Message-ID: <261410.c1783213013@nixpkgs.nixlore.dev>
In-Reply-To: <261410@nixpkgs.nixlore.dev>
References: <261410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261410#issuecomment-1783213013
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works fine on my x86_64-linux with/without cuda & aarch64-darwin machines with the following command.
```
nix-shell -p 'rWrapper.override { packages = [ (catboost.override { rLibrary = true; }) ]; }'
```
