From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vkdevicechooser: init at 1.1
Date: Wed, 13 Nov 2024 11:35:38 +0000
Message-ID: <332235.rc1840095906@nixpkgs.nixlore.dev>
In-Reply-To: <332235.patch.94a555610950@nixpkgs.nixlore.dev>
References: <332235@nixpkgs.nixlore.dev> <332235.patch.94a555610950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332235#discussion_r1840095906
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vk/vkdevicechooser/package.nix b/pkgs/by-name/vk/vkdevicechooser/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    meson
> +    jq
> +  ];
> +
> +  buildInputs = [
> +    vulkan-headers
> +    vulkan-utility-libraries
> +    ninja

```suggestion
  nativeBuildInputs = [
    meson
    ninja
    jq
  ];

  buildInputs = [
    vulkan-headers
    vulkan-utility-libraries
```
