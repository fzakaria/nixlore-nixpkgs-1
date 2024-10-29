From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gui-for-clash: init at 1.8.9
Date: Tue, 29 Oct 2024 12:17:34 +0000
Message-ID: <351924.rc1820688054@nixpkgs.nixlore.dev>
In-Reply-To: <351924.patch.1477a974e29e@nixpkgs.nixlore.dev>
References: <351924@nixpkgs.nixlore.dev> <351924.patch.1477a974e29e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351924#discussion_r1820688054
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/gui-for-clash/package.nix b/pkgs/by-name/gu/gui-for-clash/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +    owner = "GUI-for-Cores";
> +    repo = "GUI.for.Clash";
> +    rev = "v${version}";
> +    hash = "sha256-jNYMv3gPbZV2JlTV0v0NQ06HkXDzgHXuEdJrBgQ+p2g=";
> +  };
> +  frontend = stdenv.mkDerivation (finalAttrs: {
> +    inherit pname version src;
> +

We need meta here. Even though it is an internal package. Hydra will refuse to build it if we don't have meta.
