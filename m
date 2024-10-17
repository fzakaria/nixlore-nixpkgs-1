From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitmask-vpn: fix calyx build
Date: Thu, 17 Oct 2024 03:36:54 +0000
Message-ID: <348299.rc1804058868@nixpkgs.nixlore.dev>
In-Reply-To: <348299.patch.a1a52723c121@nixpkgs.nixlore.dev>
References: <348299@nixpkgs.nixlore.dev> <348299.patch.a1a52723c121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348299#discussion_r1804058868
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bitmask-vpn/default.nix b/pkgs/tools/networking/bitmask-vpn/default.nix
> @@ -25,12 +27,11 @@
>  let
>    version = "0.24.8";
>  
> -  src = fetchFromGitLab {

It's still gitlab. Why's this change? (fetchFromGitLab also has leaveDotGit)
