From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission_4-qt: support for qt6
Date: Thu, 07 Mar 2024 09:48:18 +0000
Message-ID: <293204.rc1515861636@nixpkgs.nixlore.dev>
In-Reply-To: <293204.rc1511781818@nixpkgs.nixlore.dev>
References: <293204@nixpkgs.nixlore.dev> <293204.rc1511781818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293204#discussion_r1515861636
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35617,7 +35617,9 @@ with pkgs;
>      enableCli = false;
>    };
>    transmission_4-gtk = transmission_4.override { enableGTK3 = true; };
> -  transmission_4-qt = transmission_4.override { enableQt = true; };
> +  transmission_4-qt5 = transmission_4.override { enableQt5 = true; };
> +  transmission_4-qt6 = transmission_4.override { enableQt6 = true; };
> +  transmission_4-qt = transmission_4-qt5;

We can always toggle the default later, so I'm going to go ahead and merge this.
