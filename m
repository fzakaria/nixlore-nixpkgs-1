From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neo-cowsay: set meta.mainProgram
Date: Tue, 19 Mar 2024 16:20:17 +0000
Message-ID: <297206.rc1530704420@nixpkgs.nixlore.dev>
In-Reply-To: <297206.patch.d7e05151f4d4@nixpkgs.nixlore.dev>
References: <297206@nixpkgs.nixlore.dev> <297206.patch.d7e05151f4d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297206#discussion_r1530704420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/neo-cowsay/default.nix b/pkgs/tools/misc/neo-cowsay/default.nix
> @@ -24,5 +24,7 @@ buildGoModule rec {
>      homepage = "https://github.com/Code-Hex/Neo-cowsay";
>      license = with licenses; [ artistic1 /* or */ gpl3 ];
>      maintainers = with maintainers; [ Br1ght0ne ];
> +

```suggestion
```
