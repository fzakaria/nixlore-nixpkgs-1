From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] netop: init at 0.1.4
Date: Mon, 25 Dec 2023 21:16:46 +0000
Message-ID: <276453.rc1436154400@nixpkgs.nixlore.dev>
In-Reply-To: <276453.r1795953440@nixpkgs.nixlore.dev>
References: <276453@nixpkgs.nixlore.dev> <276453.r1795953440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276453#discussion_r1436154400
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netop/package.nix b/pkgs/by-name/ne/netop/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pname = "netop";
> +  version = "0.1.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "ZingerLittleBee";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-Rnp2VNAi8BNbKqkGFoYUb4C5db5BS1P1cqpWlroTmdQ=";

```suggestion
    hash = "sha256-Rnp2VNAi8BNbKqkGFoYUb4C5db5BS1P1cqpWlroTmdQ=";
```
