From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ollama: make `rocmOverrideGfx` backward compatible
Date: Wed, 24 Jul 2024 16:14:59 +0000
Message-ID: <329561.rc1690097020@nixpkgs.nixlore.dev>
In-Reply-To: <329561.patch.339d0cd68c51@nixpkgs.nixlore.dev>
References: <329561@nixpkgs.nixlore.dev> <329561.patch.339d0cd68c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329561#discussion_r1690097020
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
> @@ -147,3 +147,6 @@ ff5c8f6cc3d1f2e017e86d50965c14b71f00567b
>  
>  # pico-sdk: switch to finalAttrs (#329438)
>  8946018b0391ae594d167f1e58497b18de068968
> +
> +# nixos/ollama: format with nixfmt-rfc-style (#329561)
> +70e758fd18cb03009fb3be691428a92e01dd5f68

Just drop this? Formatting a single file isn't that problematic
