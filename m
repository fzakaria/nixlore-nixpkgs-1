From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alda: build from source
Date: Sun, 30 Mar 2025 12:49:07 +0000
Message-ID: <393878.rc2020148678@nixpkgs.nixlore.dev>
In-Reply-To: <393878.patch.e0f88a77fb06@nixpkgs.nixlore.dev>
References: <393878@nixpkgs.nixlore.dev> <393878.patch.e0f88a77fb06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393878#discussion_r2020148678
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alda/package.nix b/pkgs/by-name/al/alda/package.nix
> @@ -1,46 +1,84 @@
> [...]
> +symlinkJoin {
> +  inherit pname version;
> +  paths = [ alda_client alda_player ];
>  
>    meta = {
>      description = "Music programming language for musicians";
>      homepage = "https://alda.io";
>      license = lib.licenses.epl10;

https://github.com/alda-lang/alda/commit/a6f213efdef127907c6d760c472c038abe753cb7
```suggestion
    license = lib.licenses.epl20;
```
