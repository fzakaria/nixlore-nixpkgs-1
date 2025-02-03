From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] part-db: init at 1.14.5
Date: Mon, 03 Feb 2025 21:09:16 +0000
Message-ID: <365249.rc1940026599@nixpkgs.nixlore.dev>
In-Reply-To: <365249.patch.10e92c183213@nixpkgs.nixlore.dev>
References: <365249@nixpkgs.nixlore.dev> <365249.patch.10e92c183213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365249#discussion_r1940026599
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/part-db/package.nix b/pkgs/by-name/pa/part-db/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    ln -s /var/log/part-db/ $out/var/log
> +    ln -s /var/cache/part-db/ $out/var/cache
> +  '';
> +
> +  meta = {
> +    description = "Open source inventory management system for your electronic components";
> +    homepage = "https://docs.part-db.de/";
> +    changelog = "https://github.com/Part-DB/Part-DB-server/releases/tag/${version}";

```suggestion
    changelog = "https://github.com/Part-DB/Part-DB-server/releases/tag/v${version}";
```
(Sorry, I did not look close enough the first time)
