From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synochat: init at 1.2.3-0232
Date: Mon, 10 Nov 2025 22:06:42 +0000
Message-ID: <378881.rc2512119168@nixpkgs.nixlore.dev>
In-Reply-To: <378881.patch.8ceec95a5528@nixpkgs.nixlore.dev>
References: <378881@nixpkgs.nixlore.dev> <378881.patch.8ceec95a5528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378881#discussion_r2512119168
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/synochat/package.nix b/pkgs/by-name/sy/synochat/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +  lsb-release,
> +  xdg-utils,
> +  xdg-user-dirs,
> +  lib,
> +  udev,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "SynologyChat";

```suggestion
  pname = "SynologyChat";
```
