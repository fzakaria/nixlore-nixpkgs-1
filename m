From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nose2pytest: init at 1.0.12
Date: Thu, 01 Aug 2024 01:59:48 +0000
Message-ID: <330725.rc1699291106@nixpkgs.nixlore.dev>
In-Reply-To: <330725.rc1699127646@nixpkgs.nixlore.dev>
References: <330725@nixpkgs.nixlore.dev> <330725.rc1699127646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330725#discussion_r1699291106
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1933,6 +1933,8 @@ with pkgs;
>      postgresql = postgresql_14;
>    };
>  
> +  nose2pytest = with python3Packages; toPythonApplication nose2pytest;

In most cases, we simply add a line to toplevel/all-packages.nix, but that is ok.
