From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlline: init at 1.12
Date: Fri, 06 Dec 2024 08:04:51 +0000
Message-ID: <359236.rc1872771989@nixpkgs.nixlore.dev>
In-Reply-To: <359236.rc1872743795@nixpkgs.nixlore.dev>
References: <359236@nixpkgs.nixlore.dev> <359236.rc1872743795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359236#discussion_r1872771989
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlline/package.nix b/pkgs/by-name/sq/sqlline/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Shell for issuing SQL to relational databases via JDBC";
> +    homepage = "https://github.com/julianhyde/sqlline";
> +    mainProgram = "sqlline";
> +    license = lib.licenses.bsd3;
> +    platforms = lib.platforms.all;

It does indeed, I will delete this tag completely and let `buildMavenPackage` handle it
