From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vkdevicechooser: init at 1.1
Date: Sun, 04 Aug 2024 14:36:05 +0000
Message-ID: <332235.rc1703233681@nixpkgs.nixlore.dev>
In-Reply-To: <332235.patch.94a555610950@nixpkgs.nixlore.dev>
References: <332235@nixpkgs.nixlore.dev> <332235.patch.94a555610950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332235#discussion_r1703233681
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vk/vkdevicechooser/package.nix b/pkgs/by-name/vk/vkdevicechooser/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Vulkan layer to force a specific device to be used";
> +    homepage = "https://github.com/aejsmith/vkdevicechooser";
> +    platforms = platforms.unix;
> +    license = licenses.mit;
> +    maintainers = [ maintainers.sigmike ];

```suggestion
    platforms = lib.platforms.unix;
    license = lib.licenses.mit;
    maintainers = [ lib.maintainers.sigmike ];
```
