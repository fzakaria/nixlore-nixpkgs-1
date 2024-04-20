From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steamtinkerlaunch: 12.12 -> 12.12-unstable-2024-05-03
Date: Sat, 20 Apr 2024 13:29:35 +0000
Message-ID: <305277.rc1573285268@nixpkgs.nixlore.dev>
In-Reply-To: <305277.patch.6496a33b4c21@nixpkgs.nixlore.dev>
References: <305277@nixpkgs.nixlore.dev> <305277.patch.6496a33b4c21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305277#discussion_r1573285268
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/steamtinkerlaunch/default.nix b/pkgs/tools/games/steamtinkerlaunch/default.nix
> @@ -14,15 +14,15 @@
>  , yad
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation {

Would be better to use

```suggestion
stdenvNoCC.mkDerivation {
```
