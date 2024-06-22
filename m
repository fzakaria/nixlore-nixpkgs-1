From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/monado: install monado-vulkan-layers
Date: Sat, 22 Jun 2024 22:53:21 +0000
Message-ID: <301044.rc1649810171@nixpkgs.nixlore.dev>
In-Reply-To: <301044.patch.dcebda8c1535@nixpkgs.nixlore.dev>
References: <301044@nixpkgs.nixlore.dev> <301044.patch.dcebda8c1535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301044#discussion_r1649810171
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monado-vulkan-layers/package.nix b/pkgs/by-name/mo/monado-vulkan-layers/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Vulkan Layers for Monado";
> +    homepage = "https://gitlab.freedesktop.org/monado/utilities/vulkan-layers";
> +    platforms = platforms.linux;
> +    license = licenses.boost;
> +    maintainers = with maintainers; [ Scrumplex passivelemon ];
> +  };

Nit

```suggestion
  meta = {
    description = "Vulkan Layers for Monado";
    homepage = "https://gitlab.freedesktop.org/monado/utilities/vulkan-layers";
    platforms = lib.platforms.linux;
    license = lib.licenses.boost;
    maintainers = with lib.maintainers; [ Scrumplex passivelemon ];
  };
```
