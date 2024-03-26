From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microsocks: init at 1.0.4
Date: Tue, 26 Mar 2024 11:43:16 +0000
Message-ID: <296852.rc1539064271@nixpkgs.nixlore.dev>
In-Reply-To: <296852.rc1538121539@nixpkgs.nixlore.dev>
References: <296852@nixpkgs.nixlore.dev> <296852.rc1538121539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296852#discussion_r1539064271
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/microsocks.nix b/nixos/modules/services/networking/microsocks.nix
> @@ -0,0 +1,140 @@
> [...]
> +        NoNewPrivileges = true;
> +        ProtectSystem = "strict";
> +        ProtectHome = true;
> +        ProtectKernelModules = true;
> +        ProtectKernelTunables = true;
> +        PrivateDevices = true;
> +        RestrictSUIDSGID = true;
> +        RestrictNamespaces = ["uts" "ipc" "pid" "user" "cgroup"];

There is also: https://hackage.haskell.org/package/nixfmt

https://github.com/NixOS/rfcs/pull/166
