From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuv: init at 3.0.1-beta.2405292059
Date: Sat, 08 Jun 2024 22:50:10 +0000
Message-ID: <316731.rc1632126789@nixpkgs.nixlore.dev>
In-Reply-To: <316731.patch.38649d653654@nixpkgs.nixlore.dev>
References: <316731@nixpkgs.nixlore.dev> <316731.patch.38649d653654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316731#discussion_r1632126789
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuv/package.nix b/pkgs/by-name/nu/nuv/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  vendorHash = "sha256-JkQbQ2NEaumXbAfsv0fNiQf/EwMs3SDLHvu7c/bU7fU=";
> +
> +  meta = with lib; {
> +    description = "Nuvolaris Almighty CLI tool";
> +    license = licenses.asl20;
> +    homepage = "https://nuvolaris.io/";
> +    maintainers = with lib.maintainers; [ msciabarra d4rkstar ];
> +    mainProgram = "nuv";

Quasi-ascii-betical.

```suggestion
    homepage = "https://nuvolaris.io/";
    description = "Nuvolaris Almighty CLI tool";
    license = lib.licenses.asl20;
    mainProgram = "nuv";
    maintainers = with lib.maintainers; [ msciabarra d4rkstar ];
```
