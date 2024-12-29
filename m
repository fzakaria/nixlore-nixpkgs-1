From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Improve COSMIC support on NixOS
Date: Sun, 29 Dec 2024 13:40:23 +0000
Message-ID: <369113.rc1899133950@nixpkgs.nixlore.dev>
In-Reply-To: <369113.patch.360f951efc16@nixpkgs.nixlore.dev>
References: <369113@nixpkgs.nixlore.dev> <369113.patch.360f951efc16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369113#discussion_r1899133950
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/libcosmicAppHook/default.nix b/pkgs/build-support/setup-hooks/libcosmicAppHook/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +        "wayland-client"
> +        # propagated from vulkan-loader
> +        "vulkan"
> +      ]
> +    );
> +  };
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
For every other package as well.
