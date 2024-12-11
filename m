From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hot-resize: init
Date: Wed, 11 Dec 2024 14:44:25 +0000
Message-ID: <357523.rc1880334898@nixpkgs.nixlore.dev>
In-Reply-To: <357523.rc1880267560@nixpkgs.nixlore.dev>
References: <357523@nixpkgs.nixlore.dev> <357523.rc1880267560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357523#discussion_r1880334898
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/hot-resize.nix b/nixos/modules/services/system/hot-resize.nix
> @@ -0,0 +1,140 @@
> [...]
> +        pkgs.btrfs-progs
> +      ];
> +
> +      serviceConfig = {
> +        Type = "oneshot";
> +        RemainAfterExit = false;
> +        ExecStart = pkgs.writeShellScript "resize-fs" ''
> +          set -euo pipefail

Hi,

Sorry, i don't necessarily have the understanding of whether it's a joke or not.
I can check this via shellcheck if you want I usually do it already.

Best Regards
