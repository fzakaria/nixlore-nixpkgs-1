From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modprobed-db: init at 2.46
Date: Sat, 13 Jan 2024 23:24:28 +0000
Message-ID: <280831.rc1451620442@nixpkgs.nixlore.dev>
In-Reply-To: <280831.patch.08c9ea860679@nixpkgs.nixlore.dev>
References: <280831@nixpkgs.nixlore.dev> <280831.patch.08c9ea860679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280831#discussion_r1451620442
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modprobed-db/package.nix b/pkgs/by-name/mo/modprobed-db/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/graysky2/modprobed-db";
> +    description = "Useful utility for users wishing to build a minimal kernel via a make localmodconfig";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ NotAShelf ];
> +    mainProgram = pname;

https://github.com/NixOS/nixpkgs/pull/278611

```suggestion
    mainProgram = "modprobed-db";
```
