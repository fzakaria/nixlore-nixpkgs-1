From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.example-robot-data: 4.0.8 -> 4.0.9
Date: Mon, 04 Dec 2023 10:13:34 +0000
Message-ID: <271903.rc1413645751@nixpkgs.nixlore.dev>
In-Reply-To: <271903.rc1413450877@nixpkgs.nixlore.dev>
References: <271903@nixpkgs.nixlore.dev> <271903.rc1413450877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271903#discussion_r1413645751
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/example-robot-data/default.nix b/pkgs/development/libraries/example-robot-data/default.nix
> @@ -8,14 +8,14 @@
> [...]
>    pname = "example-robot-data";
> -  version = "4.0.8";
> +  version = "4.0.9";
>  
>    src = fetchFromGitHub {
>      owner = "Gepetto";
> -    repo = finalAttrs.pname;
> +    repo = "example-robot-data";

By using `finalAttrs` it becomes possible to override `pname` consistently, but here we absolutely don't want `src.repo` to change.
