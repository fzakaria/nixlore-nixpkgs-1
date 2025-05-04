From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lifeograph: 2.0.3 -> 3.0.1
Date: Sun, 04 May 2025 09:41:16 +0000
Message-ID: <404068.rc2072570472@nixpkgs.nixlore.dev>
In-Reply-To: <404068.patch.0f712d384a10@nixpkgs.nixlore.dev>
References: <404068@nixpkgs.nixlore.dev> <404068.patch.0f712d384a10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404068#discussion_r2072570472
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lifeograph/package.nix b/pkgs/by-name/li/lifeograph/package.nix
> @@ -34,21 +35,22 @@ stdenv.mkDerivation rec {
> [...]
> -      --replace "Exec=" "Exec=$out/bin/"
> +      --replace-fail "Exec=" "Exec=$out/bin/"
>    '';
>  
> -  meta = with lib; {
> +  meta = {
>      homepage = "https://lifeograph.sourceforge.net/wiki/Main_Page";
>      description = "Lifeograph is an off-line and private journal and note taking application";

```suggestion
    description = "Off-line and private journal and note taking application";
```
