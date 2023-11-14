From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docuseal: init at 2.1.7
Date: Tue, 14 Nov 2023 22:16:32 +0000
Message-ID: <266880.rc1393373757@nixpkgs.nixlore.dev>
In-Reply-To: <266880.patch.cf594a3b838f@nixpkgs.nixlore.dev>
References: <266880@nixpkgs.nixlore.dev> <266880.patch.cf594a3b838f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266880#discussion_r1393373757
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/docuseal.nix b/nixos/modules/services/web-apps/docuseal.nix
> @@ -0,0 +1,174 @@
> [...]
> +        # System Call Filtering
> +        SystemCallFilter = [ "@system-service" "~@privileged" ];
> +        # User and group
> +        User = cfg.user;
> +        Group = cfg.group;
> +        DynamicUser = true;
> +        # Working directory
> +        WorkingDirectory = cfg.package;

That looks wrong.
