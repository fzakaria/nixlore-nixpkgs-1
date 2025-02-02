From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nebula: add CAP_NET_BIND_SERVICE when lighthouse node serves DNS
Date: Sun, 02 Feb 2025 04:01:11 +0000
Message-ID: <353665.rc1938394646@nixpkgs.nixlore.dev>
In-Reply-To: <353665.patch.40567b6b8ddc@nixpkgs.nixlore.dev>
References: <353665@nixpkgs.nixlore.dev> <353665.patch.40567b6b8ddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353665#discussion_r1938394646
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
> @@ -84,6 +84,28 @@ in
>                  description = "Whether this node is a relay.";
>                };
>  
> +              lighthouse.serveDns = lib.mkOption {

May be a good idea to move this to `lighthouse.dns.enable` so it's all under the same set of options.
