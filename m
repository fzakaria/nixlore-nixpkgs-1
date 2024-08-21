From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: use unique path for devicetree blob
Date: Wed, 21 Aug 2024 15:11:37 +0000
Message-ID: <336263.c2302323835@nixpkgs.nixlore.dev>
In-Reply-To: <336263@nixpkgs.nixlore.dev>
References: <336263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336263#issuecomment-2302323835
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT this will break for anyone that has their store path set to something other than `/nix/store`. I think, unfortunately, a regex for the b32 hash string, is the best approach.
