From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egglog: unstable-2023-09-12 -> 0-unstable-2024-01-26
Date: Fri, 26 Jan 2024 23:02:59 +0000
Message-ID: <283906.rc1468224879@nixpkgs.nixlore.dev>
In-Reply-To: <283906.patch.a04f9a5e9e85@nixpkgs.nixlore.dev>
References: <283906@nixpkgs.nixlore.dev> <283906.patch.a04f9a5e9e85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283906#discussion_r1468224879
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/egglog/default.nix b/pkgs/applications/science/logic/egglog/default.nix
> @@ -5,21 +5,21 @@
>  
>  rustPlatform.buildRustPackage {
>    pname = "egglog";
> -  version = "unstable-2023-09-12";
> +  version = "unstable-2024-01-26";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming

version must start with a number
