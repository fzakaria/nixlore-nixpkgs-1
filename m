From: "nagymathev" <nagymathev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ftb-app: init at 1.27.2
Date: Sat, 15 Feb 2025 22:37:51 +0000
Message-ID: <382405.rc1957203000@nixpkgs.nixlore.dev>
In-Reply-To: <382405.rc1957201402@nixpkgs.nixlore.dev>
References: <382405@nixpkgs.nixlore.dev> <382405.rc1957201402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382405#discussion_r1957203000
X-GitHub-Login: nagymathev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ft/ftb-app/package.nix b/pkgs/by-name/ft/ftb-app/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    meta = {
> +      description = "Feed the Beast desktop app";
> +      homepage = "https://www.feed-the-beast.com/ftb-app";
> +      changelog = "https://www.feed-the-beast.com/ftb-app/changes#${version}";
> +      license = lib.licenses.lgpl21Only;
> +      maintainers = with lib.maintainers; [ nagymathev ];
> +      mainProgram = "ftb-app";
> +      platforms = lib.platforms.linux;

How would you go about supporting ARM too?
