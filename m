From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maltego: init at 4.6.0
Date: Wed, 03 Jan 2024 23:42:11 +0000
Message-ID: <276997.rc1441099151@nixpkgs.nixlore.dev>
In-Reply-To: <276997.rc1439057992@nixpkgs.nixlore.dev>
References: <276997@nixpkgs.nixlore.dev> <276997.rc1439057992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276997#discussion_r1441099151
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

That's usually less complex and more correct with overwrites.
