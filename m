From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrio-desktop: re-add tetrio-plus, now from source
Date: Wed, 03 Apr 2024 18:41:12 +0000
Message-ID: <301169.rc1550275882@nixpkgs.nixlore.dev>
In-Reply-To: <301169.patch.3e9e7d092f59@nixpkgs.nixlore.dev>
References: <301169@nixpkgs.nixlore.dev> <301169.patch.3e9e7d092f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301169#discussion_r1550275882
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetrio-desktop/tetrio-plus.nix b/pkgs/by-name/te/tetrio-desktop/tetrio-plus.nix
> @@ -0,0 +1,139 @@
> [...]
> +    doCheck = false;
> +
> +    meta = {
> +      description = "A self contained toolkit for creating, editing, and previewing TPSE files";
> +      homepage = "https://gitlab.com/UniQMG/tpsecore";
> +      license = lib.licenses.mit;
> +      maintainers = with lib.maintainers; [ huantian ];
> +      platforms = lib.platforms.linux;

Even though this is a wasm library, I think it's right to set this to linux since that's the platform upon which it's built
