From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Fri, 02 Aug 2024 13:26:16 +0000
Message-ID: <330917.rc1701848213@nixpkgs.nixlore.dev>
In-Reply-To: <330917.patch.215f790d4be7@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev> <330917.patch.215f790d4be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#discussion_r1701848213
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/cachyos-kernels.nix b/pkgs/os-specific/linux/kernel/cachyos-kernels.nix
> @@ -0,0 +1,312 @@
> [...]
> +      NEED_TASKS_RCU = yes;
> +      TASKS_RCU = yes;
> +      FORCE_TASKS_RUDE_RCU = unset;
> +      TASKS_RUDE_RCU = yes;
> +      FORCE_TASKS_TRACE_RCU = unset;
> +      TASKS_TRACE_RCU = yes;
> +      RCU_STALL_COMMON = yes;
> +      RCU_NEED_SEGCBLIST = yes;

`RCU_NEED_SEGCBLIST` is on if TREE_RCU, TREE_SRCU or TASKS_RCU_GENERIC
