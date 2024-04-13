From: "merspieler" <merspieler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 4d-minesweeper: Init at 2.0
Date: Sat, 13 Apr 2024 23:03:20 +0000
Message-ID: <303710.rc1564305044@nixpkgs.nixlore.dev>
In-Reply-To: <303710.rc1564267891@nixpkgs.nixlore.dev>
References: <303710@nixpkgs.nixlore.dev> <303710.rc1564267891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303710#discussion_r1564305044
X-GitHub-Login: merspieler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/4d/4d-minesweeper/package.nix b/pkgs/by-name/4d/4d-minesweeper/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  dontStrip = true;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/gapophustu/4D-Minesweeper";
> +    description = "A 4D Minesweeper game written in Godot";
> +    license = licenses.mpl20;
> +    platforms   = platforms.linux;
> +    maintainers = with maintainers; [ nayala ];

thanks
So if I change the package name as you suggested, this would be resolved too as it matches then, right?
