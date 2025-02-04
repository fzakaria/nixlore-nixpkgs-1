From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean4: 4.15.0 -> 4.16.0
Date: Tue, 04 Feb 2025 13:54:33 +0000
Message-ID: <379168.rc1941216598@nixpkgs.nixlore.dev>
In-Reply-To: <379168.rc1941185889@nixpkgs.nixlore.dev>
References: <379168@nixpkgs.nixlore.dev> <379168.rc1941185889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379168#discussion_r1941216598
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
> @@ -13,13 +13,13 @@
> [...]
>    pname = "lean4";
> -  version = "4.15.0";
> +  version = "4.16.0";
>  
>    src = fetchFromGitHub {
>      owner = "leanprover";
>      repo = "lean4";
>      rev = "v${finalAttrs.version}";

this is not the topic of this PR.
