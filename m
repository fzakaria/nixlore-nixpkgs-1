From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clementine: unstable-2022-04-11 -> 1.4.rc2-unstable-2024-05-12
Date: Sat, 11 May 2024 10:52:55 +0000
Message-ID: <310821.rc1597422553@nixpkgs.nixlore.dev>
In-Reply-To: <310821.patch.5ca93445d815@nixpkgs.nixlore.dev>
References: <310821@nixpkgs.nixlore.dev> <310821.patch.5ca93445d815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310821#discussion_r1597422553
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
> @@ -50,12 +50,12 @@ let
>    withCloud = config.clementine.cloud or true;
>  in mkDerivation {
>    pname = "clementine";
> -  version = "unstable-2022-04-11";
> +  version = "unstable-2023-10-02";

```suggestion
  version = "1.3.1-unstable-2023-10-02";
```
