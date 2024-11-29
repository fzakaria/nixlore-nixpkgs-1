From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlline: init at 1.12
Date: Fri, 29 Nov 2024 09:02:15 +0000
Message-ID: <359236.rc1863183301@nixpkgs.nixlore.dev>
In-Reply-To: <359236.patch.abe6f1d91b14@nixpkgs.nixlore.dev>
References: <359236@nixpkgs.nixlore.dev> <359236.patch.abe6f1d91b14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359236#discussion_r1863183301
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlline/package.nix b/pkgs/by-name/sq/sqlline/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Shell for issuing SQL to relational databases via JDBC";
> +    homepage = "https://github.com/julianhyde/sqlline";
> +    license = licenses.bsd3;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ taranarmo ];
> +  };

```suggestion
  meta = {
    description = "Shell for issuing SQL to relational databases via JDBC";
    homepage = "https://github.com/julianhyde/sqlline";
    license = lib.licenses.bsd3;
    platforms = lib.platforms.all;
    maintainers = with lib.maintainers; [ taranarmo ];
  };
```
