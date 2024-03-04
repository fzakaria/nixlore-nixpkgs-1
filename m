From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] armagetronad.*: 0.2.9.1.1 -> 0.2.9.2.3
Date: Mon, 04 Mar 2024 23:05:40 +0000
Message-ID: <284626.rc1511909335@nixpkgs.nixlore.dev>
In-Reply-To: <284626.patch.f744631376da@nixpkgs.nixlore.dev>
References: <284626@nixpkgs.nixlore.dev> <284626.patch.f744631376da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284626#discussion_r1511909335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/armagetronad/default.nix b/pkgs/games/armagetronad/default.nix
> @@ -154,20 +156,22 @@ let
> [...]
> +          {
> +            # Allow both a "dedicated" passthru and a passthru for all the options other than the latest version, which this is.
> +            dedicated = mkArmagetron fn true;
> +          };
>  
>        meta = with lib; {
> +        mainProgram = pname;
>          homepage = "http://armagetronad.org";

```suggestion
        homepage = "https://www.armagetronad.org/";
```
