From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] part-db: init at 1.14.5
Date: Mon, 03 Feb 2025 20:09:51 +0000
Message-ID: <365249.rc1939961285@nixpkgs.nixlore.dev>
In-Reply-To: <365249.patch.10e92c183213@nixpkgs.nixlore.dev>
References: <365249@nixpkgs.nixlore.dev> <365249.patch.10e92c183213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365249#discussion_r1939961285
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/part-db/package.nix b/pkgs/by-name/pa/part-db/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    ln -s /var/cache/part-db/ $out/var/cache
> +  '';
> +
> +  meta = {
> +    description = "Part-DB is an Open source inventory management system for your electronic components";
> +    homepage = "https://docs.part-db.de/";
> +    changelog = "https://github.com/Part-DB/Part-DB-server/releases/tag/${srcWithVendor.src.rev}";
> +    license = lib.licenses.agpl3Only;

```suggestion
    license = lib.licenses.agpl3Plus;
```
https://github.com/Part-DB/Part-DB-server?tab=readme-ov-file#license
