From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vkd3d: 1.10 -> 1.12
Date: Tue, 12 Mar 2024 17:15:07 +0000
Message-ID: <294280.rc1521848102@nixpkgs.nixlore.dev>
In-Reply-To: <294280@nixpkgs.nixlore.dev>
References: <294280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294280#discussion_r1521848102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vk/vkd3d-proton/package.nix b/pkgs/by-name/vk/vkd3d-proton/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    meson
> +    ninja
> +    wine
> +  ];
> +
> +  strictDeps = true;
> +
> +  prePatch = let

```suggestion
  postPatch = let
```
We don't want to break patches
