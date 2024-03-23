From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Sat, 23 Mar 2024 17:01:32 +0000
Message-ID: <297434.rc1536662314@nixpkgs.nixlore.dev>
In-Reply-To: <297434.patch.0849e0fe7a9c@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev> <297434.patch.0849e0fe7a9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#discussion_r1536662314
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ly.nix b/nixos/tests/ly.nix
> @@ -0,0 +1,37 @@
> [...]
> +      save = false;
> +    };
> +    services.xserver.displayManager.defaultSession = "none+icewm";
> +    services.xserver.windowManager.icewm.enable = true;
> +  };
> +
> +  globalTimeout = 30;
> +


```suggestion
```
This could easily fail on the high load hydra builders
