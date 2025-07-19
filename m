From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Sat, 19 Jul 2025 10:35:06 +0000
Message-ID: <329496.rc2217273491@nixpkgs.nixlore.dev>
In-Reply-To: <329496.patch.62c1e97c35a7@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev> <329496.patch.62c1e97c35a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#discussion_r2217273491
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/lemurs/lemurs-wayland-script.nix b/nixos/tests/lemurs/lemurs-wayland-script.nix
> @@ -0,0 +1,50 @@
> [...]
> +      stunkymonkey
> +    ];
> +  };
> +
> +  nodes.machine =
> +    { lib, config, ... }:
> +    {
> +      imports = [ ./common/user-account.nix ];

```suggestion
      imports = [ ../common/user-account.nix ];
```
