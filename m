From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/murmur: support setting custom stateDir, user and group
Date: Wed, 16 Oct 2024 02:02:47 +0000
Message-ID: <348534.rc1802229494@nixpkgs.nixlore.dev>
In-Reply-To: <348534.patch.59b354da6476@nixpkgs.nixlore.dev>
References: <348534@nixpkgs.nixlore.dev> <348534.patch.59b354da6476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348534#discussion_r1802229494
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -343,6 +351,7 @@ in
>          ProtectKernelModules = true;
>          ProtectKernelTunables = true;
>          ProtectSystem = "full";
> +        ReadWritePaths = [ cfg.stateDir ];

This won't have any effect at the moment, and also goes beyond what the patch says. Please remove.
