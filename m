From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allmark: migrate to buildGoModule
Date: Mon, 10 Jun 2024 15:01:56 +0000
Message-ID: <318220.rc1633407906@nixpkgs.nixlore.dev>
In-Reply-To: <318220.patch.f27bd6fd0a2b@nixpkgs.nixlore.dev>
References: <318220@nixpkgs.nixlore.dev> <318220.patch.f27bd6fd0a2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318220#discussion_r1633407906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/allmark/package.nix b/pkgs/by-name/al/allmark/package.nix
> @@ -11,18 +15,25 @@ buildGoPackage rec {
> [...]
>    postInstall = ''
>      mv $out/bin/{cli,allmark}
>    '';
>  
> -  meta = with lib; {
> -    description = "Cross-platform markdown web server";
> +  meta = {
> +    description = "A cross-platform markdown web server";

```suggestion
    description = "Cross-platform markdown web server";
```
