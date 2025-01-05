From: "sigmike" <sigmike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vkdevicechooser: init at 1.1
Date: Sun, 05 Jan 2025 16:45:45 +0000
Message-ID: <332235.rc1903304905@nixpkgs.nixlore.dev>
In-Reply-To: <332235.rc1903150197@nixpkgs.nixlore.dev>
References: <332235@nixpkgs.nixlore.dev> <332235.rc1903150197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332235#discussion_r1903304905
X-GitHub-Login: sigmike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vk/vkdevicechooser/package.nix b/pkgs/by-name/vk/vkdevicechooser/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    vulkan-headers
> +    vulkan-utility-libraries
> +  ];
> +
> +  # Help vulkan-loader find the validation layers

I changed that to "the layer".
