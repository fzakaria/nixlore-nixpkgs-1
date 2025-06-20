From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtklock-powerbar-module: Fix systemctl command paths
Date: Fri, 20 Jun 2025 16:17:16 +0000
Message-ID: <418468.rc2159327062@nixpkgs.nixlore.dev>
In-Reply-To: <418468.patch.493b704080cf@nixpkgs.nixlore.dev>
References: <418468@nixpkgs.nixlore.dev> <418468.patch.493b704080cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418468#discussion_r2159327062
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtklock-powerbar-module/package.nix b/pkgs/by-name/gt/gtklock-powerbar-module/package.nix
> @@ -28,6 +29,17 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [ gtk3 ];
>  
> +  patchPhase =

```suggestion
  postPatch =
```
