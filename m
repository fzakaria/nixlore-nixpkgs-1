From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tome2: 2.4 -> 2.4-unstable-2025-02-17
Date: Mon, 16 Sep 2024 07:58:53 +0000
Message-ID: <338189.rc1760694447@nixpkgs.nixlore.dev>
In-Reply-To: <338189@nixpkgs.nixlore.dev>
References: <338189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338189#discussion_r1760694447
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tome2/default.nix b/pkgs/games/tome2/default.nix
> @@ -17,13 +17,13 @@ let
>  
>  in stdenv.mkDerivation {
>    inherit pname;
> -  version = "2.4";
> +  version = "2.4-unstable-2023-02-10";

```suggestion
  version = "2.4-unstable-2024-09-12";
```
