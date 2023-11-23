From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildLuarocksPackage: save luarocks config as derivation
Date: Thu, 23 Nov 2023 12:53:24 +0000
Message-ID: <269402.c1824384761@nixpkgs.nixlore.dev>
In-Reply-To: <269402@nixpkgs.nixlore.dev>
References: <269402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269402#issuecomment-1824384761
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran nixpkgs-review and only nvim-luaclient and openresty are broken for lua5.4, which is probably the case on master already. Rebuilded my system just fine too. It shows a lot of rebuilds but as usual it's plenty of very small packages  so master should be fine.
