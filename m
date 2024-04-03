From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/yazi: support plugins and flavors
Date: Wed, 03 Apr 2024 14:36:59 +0000
Message-ID: <295846.c2034806463@nixpkgs.nixlore.dev>
In-Reply-To: <295846@nixpkgs.nixlore.dev>
References: <295846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295846#issuecomment-2034806463
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer to see plugin support in pkgs/by-name/ya/yazi/package.nix, modules should be kind of last resort IMO. The module could keep the extensions but the implementation should live in the wrapper. 
It would makes the features accessible outside of nixos (includign home-manager)
