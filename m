From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maltego: init at 4.6.0
Date: Mon, 01 Jan 2024 16:50:25 +0000
Message-ID: <276997.rc1439057992@nixpkgs.nixlore.dev>
In-Reply-To: <276997.patch.4b1dcd356d0d@nixpkgs.nixlore.dev>
References: <276997@nixpkgs.nixlore.dev> <276997.patch.4b1dcd356d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276997#discussion_r1439057992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maltego/package.nix b/pkgs/by-name/ma/maltego/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  '';
> +
> +    desktopItems = [
> +    (makeDesktopItem {
> +      name = finalAttrs.pname;
> +      desktopName = "Maltego";
> +      exec = finalAttrs.meta.mainProgram;
> +      icon = finalAttrs.pname;

I don't think the icon file is following pname. Also this meta programming is usually unecessary and just complicates things.
