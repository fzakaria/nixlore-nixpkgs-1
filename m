From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nebula: add CAP_NET_BIND_SERVICE when lighthouse node serves DNS
Date: Tue, 04 Feb 2025 08:32:59 +0000
Message-ID: <353665.rc1940722287@nixpkgs.nixlore.dev>
In-Reply-To: <353665.rc1938394646@nixpkgs.nixlore.dev>
References: <353665@nixpkgs.nixlore.dev> <353665.rc1938394646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353665#discussion_r1940722287
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
> @@ -84,6 +84,28 @@ in
>                  description = "Whether this node is a relay.";
>                };
>  
> +              lighthouse.serveDns = lib.mkOption {

ok, respun
