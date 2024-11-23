From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: 0.0.21 -> 0.0.23
Date: Sat, 23 Nov 2024 05:46:30 +0000
Message-ID: <358324.rc1855091706@nixpkgs.nixlore.dev>
In-Reply-To: <358324.patch.de4a766794e7@nixpkgs.nixlore.dev>
References: <358324@nixpkgs.nixlore.dev> <358324.patch.de4a766794e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358324#discussion_r1855091706
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmfakecloud/package.nix b/pkgs/by-name/rm/rmfakecloud/package.nix
> @@ -9,13 +9,13 @@
> [...]
>  buildGoModule rec {
>    pname = "rmfakecloud";
> -  version = "0.0.21";
> +  version = "0.0.22";
>  
>    src = fetchFromGitHub {
>      owner = "ddvk";
>      repo = pname;

#277994
