From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] digital: fix desktop item and copy icons
Date: Thu, 02 May 2024 13:39:11 +0000
Message-ID: <305171.rc1587654572@nixpkgs.nixlore.dev>
In-Reply-To: <305171.rc1571542404@nixpkgs.nixlore.dev>
References: <305171@nixpkgs.nixlore.dev> <305171.rc1571542404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305171#discussion_r1587654572
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/digital/default.nix b/pkgs/applications/science/electronics/digital/default.nix
> @@ -3,17 +3,18 @@
> [...]
> -    desktopName = pkgDescription;
> +    name = pname;
> +    desktopName = "Digital";
>      comment = "Easy-to-use digital logic designer and circuit simulator";
> -    exec = "digital";
> -    icon = "digital";
> +    exec = pname;
> +    icon = pname;

It's, well, okay, 🫠
