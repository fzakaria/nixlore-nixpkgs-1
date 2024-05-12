From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boosteroid: init at 1.8.4
Date: Sun, 12 May 2024 08:43:05 +0000
Message-ID: <300361.rc1597583689@nixpkgs.nixlore.dev>
In-Reply-To: <300361.patch.c5da52e1f2c7@nixpkgs.nixlore.dev>
References: <300361@nixpkgs.nixlore.dev> <300361.patch.c5da52e1f2c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300361#discussion_r1597583689
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boosteroid/package.nix b/pkgs/by-name/bo/boosteroid/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://boosteroid.com/downloads/";
> +    description = "Boosteroid cloud gaming client";
> +    maintainers = with maintainers; [cab404];
> +    license = licenses.unfree;
> +    platforms = ["x86_64-linux"];

Consider adding
```nix
mainProgram = "Boosteroid";
```
It should maybe also be lowercased...?
