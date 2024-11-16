From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] upscaler: init at 1.4.0
Date: Sat, 16 Nov 2024 16:39:40 +0000
Message-ID: <356497.rc1845064278@nixpkgs.nixlore.dev>
In-Reply-To: <356497.patch.73db838c1526@nixpkgs.nixlore.dev>
References: <356497@nixpkgs.nixlore.dev> <356497.patch.73db838c1526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356497#discussion_r1845064278
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vulkan/default.nix b/pkgs/development/python-modules/vulkan/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "vulkan"
> +  ];
> +
> +  meta = {
> +    description = "The ultimate Python binding for Vulkan API";

```suggestion
    description = "Ultimate Python binding for Vulkan API";
```
See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
