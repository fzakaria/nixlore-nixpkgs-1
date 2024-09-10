From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlitestudio: init at 3.4.4
Date: Tue, 10 Sep 2024 13:46:40 +0000
Message-ID: <336505.rc1752013208@nixpkgs.nixlore.dev>
In-Reply-To: <336505.patch.f92d7e0351d7@nixpkgs.nixlore.dev>
References: <336505@nixpkgs.nixlore.dev> <336505.patch.f92d7e0351d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336505#discussion_r1752013208
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlitestudio/package.nix b/pkgs/by-name/sq/sqlitestudio/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +      ../../SQLiteStudio3/guiSQLiteStudio/img/sqlitestudio.svg \
> +      $out/share/pixmaps/sqlitestudio.svg
> +  '';
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {
> +    description = "A free, open source, multi-platform SQLite database manager";

```suggestion
    description = "Free, open source, multi-platform SQLite database manager";
```
