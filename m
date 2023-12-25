From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] netop: init at 0.1.4
Date: Mon, 25 Dec 2023 21:16:35 +0000
Message-ID: <276453.rc1436154366@nixpkgs.nixlore.dev>
In-Reply-To: <276453.r1795953440@nixpkgs.nixlore.dev>
References: <276453@nixpkgs.nixlore.dev> <276453.r1795953440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276453#discussion_r1436154366
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netop/package.nix b/pkgs/by-name/ne/netop/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "netop";
> +  version = "0.1.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "ZingerLittleBee";
> +    repo = pname;

As pname is not considered the same as the repo name I suggest changing it to this:
```suggestion
    repo = "netop";
```
