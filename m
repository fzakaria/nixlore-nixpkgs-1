From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashgbx: init at 3.37
Date: Thu, 29 Feb 2024 23:10:42 +0000
Message-ID: <291763.rc1508296419@nixpkgs.nixlore.dev>
In-Reply-To: <291763.patch.c22f28f85a32@nixpkgs.nixlore.dev>
References: <291763@nixpkgs.nixlore.dev> <291763.patch.c22f28f85a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291763#discussion_r1508296419
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashgbx/package.nix b/pkgs/by-name/fl/flashgbx/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +      categories = [ "Utility" ];
> +    };
> +  in builtins.map makeDesktopItem [
> +    common
> +    (common // {
> +      name = "${common.name}";
> +      exec = "${common.exec}";
> +    })

it's unclear to me what exactly this is doing.  as far as i can tell it is overriding `common.name` with `common.name`, which seems like it wouldn't do anything?
