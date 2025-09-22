From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foldit: init at 52
Date: Mon, 22 Sep 2025 11:24:43 +0000
Message-ID: <390321.rc2367793912@nixpkgs.nixlore.dev>
In-Reply-To: <390321.patch.d2138d195578@nixpkgs.nixlore.dev>
References: <390321@nixpkgs.nixlore.dev> <390321.patch.d2138d195578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390321#discussion_r2367793912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foldit/package.nix b/pkgs/by-name/fo/foldit/package.nix
> @@ -0,0 +1,177 @@
> [...]
> +      ''
> +        runHook preInstall
> +
> +        mkdir -p ${phome}
> +        cp -r * ${phome}
> +
> +        mkdir -p $out/bin
> +        makeWrapper ${phome}/Foldit $out/bin/Foldit \

Can we make a more standard layout where the files are in opt or share?
