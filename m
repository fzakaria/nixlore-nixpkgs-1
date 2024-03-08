From: "savedra1" <savedra1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clipse: init at 0.0.6
Date: Fri, 08 Mar 2024 08:42:01 +0000
Message-ID: <293722.rc1517405828@nixpkgs.nixlore.dev>
In-Reply-To: <293722.rc1516814506@nixpkgs.nixlore.dev>
References: <293722@nixpkgs.nixlore.dev> <293722.rc1516814506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293722#discussion_r1517405828
X-GitHub-Login: savedra1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clipse/package.nix b/pkgs/by-name/cl/clipse/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-DLvYTPlLkp98zCzmbeL68B7mHl7RY3ee9rL30vYm5Ow=";
> +  };
> +
> +  vendorHash = "sha256-GIUEx4h3xvLySjBAQKajby2cdH8ioHkv8aPskHN0V+w=";
> +
> +  meta = {
> +    description = "A useful clipboard manager TUI for Unix";

Thanks both - have updated your suggestions now @SuperSandro2000 :+1:
