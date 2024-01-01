From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galleta: init at 20040505_1
Date: Mon, 01 Jan 2024 20:30:53 +0000
Message-ID: <278094.rc1439081274@nixpkgs.nixlore.dev>
In-Reply-To: <278094.patch.7efe9fdbcac3@nixpkgs.nixlore.dev>
References: <278094@nixpkgs.nixlore.dev> <278094.patch.7efe9fdbcac3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278094#discussion_r1439081274
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/galleta/package.nix b/pkgs/by-name/ga/galleta/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Examine the contents of the IE's cookie files for forensic purposes";
> +    mainProgram = "galleta";
> +    homepage = "https://sourceforge.net/projects/odessa/files/Galleta";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = with platforms; linux ++ darwin;
> +    license = licenses.gpl2;

The file header of `galleta.c` looks like the content of the 3-Clause BSD license.

 ```suggestion
     license = licenses.bsd3;
```
