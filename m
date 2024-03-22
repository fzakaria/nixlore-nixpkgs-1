From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kernel: fix builds for linux_lqx and linux_{4_19,5_4}_hardened
Date: Fri, 22 Mar 2024 13:56:28 +0000
Message-ID: <298049.rc1535628275@nixpkgs.nixlore.dev>
In-Reply-To: <298049.patch.9804a6c7031b@nixpkgs.nixlore.dev>
References: <298049@nixpkgs.nixlore.dev> <298049.patch.9804a6c7031b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298049#discussion_r1535628275
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
> @@ -93,6 +93,8 @@ let
>        RT_GROUP_SCHED = lib.mkForce (option no);
>        SCHED_AUTOGROUP = lib.mkForce (option no);
>        SCHED_CORE = lib.mkForce (option no);
> +      UCLAMP_TASK = lib.mkForce (option no);
> +      UCLAMP_TASK_GROUP = lib.mkForce (option no);

Sure.
