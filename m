From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microsocks: init at 1.0.4
Date: Tue, 26 Mar 2024 06:09:15 +0000
Message-ID: <296852.rc1538640186@nixpkgs.nixlore.dev>
In-Reply-To: <296852.rc1538121539@nixpkgs.nixlore.dev>
References: <296852@nixpkgs.nixlore.dev> <296852.rc1538121539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296852#discussion_r1538640186
X-GitHub-Login: Ramblurr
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

A formatter would be nice. All the nits you've identified are table stakes for any formatter.

It's quite a shame that [Alejandra](https://github.com/kamadorueda/alejandra)
isn't formatting how you'd like since it seems to be the most common formatter. 

Anyways I'll fix them up.
