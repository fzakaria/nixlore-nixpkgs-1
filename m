From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] outfly: init at v0.14.0
Date: Tue, 26 Nov 2024 18:32:21 +0000
Message-ID: <337116.rc1859056082@nixpkgs.nixlore.dev>
In-Reply-To: <337116.rc1859009861@nixpkgs.nixlore.dev>
References: <337116@nixpkgs.nixlore.dev> <337116.rc1859009861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337116#discussion_r1859056082
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/outfly/package.nix b/pkgs/by-name/ou/outfly/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +      name = "outfly";
> +      exec = "outfly";
> +      desktopName = "OutFly";
> +      categories = [ "Game" ];
> +    })
> +  ];
> +  meta = {
> +    description = "A breathtaking 3D space game in the rings of Jupiter";

thanks for noticing
