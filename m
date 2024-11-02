From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulkan-hdr-layer-kwin6: init at 0-unstable-2024-10-19
Date: Sat, 02 Nov 2024 09:50:51 +0000
Message-ID: <345805.rc1826537190@nixpkgs.nixlore.dev>
In-Reply-To: <345805.patch.f28124f58a6d@nixpkgs.nixlore.dev>
References: <345805@nixpkgs.nixlore.dev> <345805.patch.f28124f58a6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345805#discussion_r1826537190
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix b/pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    wayland-scanner
> +    wayland
> +  ];
> +
> +  src = fetchgit {
> +    url = "https://github.com/Zamundaaa/VK_hdr_layer.git";
> +    rev = "e47dc6d";
> +    hash = "sha256-qy1faOE4eHnHHiNnhdXroCi2FKGezYoHkg0kufFBMhM=";

```suggestion
    rev = "e173f2617262664901039e3c821929afce05d2c1";
    hash = "sha256-hBxRwbn29zFeHcRpfMF6I4piSASpN2AvZY0ci5Utj4U=";
```
