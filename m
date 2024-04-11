From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiramisu: 2.0.20211107 -> 2.0-unstable-2023-03-29
Date: Thu, 11 Apr 2024 20:59:30 +0000
Message-ID: <302397.rc1561701029@nixpkgs.nixlore.dev>
In-Reply-To: <302397.patch.2b54af67e188@nixpkgs.nixlore.dev>
References: <302397@nixpkgs.nixlore.dev> <302397.patch.2b54af67e188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302397#discussion_r1561701029
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tiramisu/default.nix b/pkgs/applications/misc/tiramisu/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "tiramisu";
> -  version = "2.0.20211107";
> +  version = "2.0-unstable-2023-03-29";

can you leave a comment why version is not `2.0.20211107-unstable-2023-03-29`
