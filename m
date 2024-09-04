From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aiken: 1.0.29-alpha -> 1.1.0
Date: Wed, 04 Sep 2024 02:56:23 +0000
Message-ID: <339385.rc1742920232@nixpkgs.nixlore.dev>
In-Reply-To: <339385.patch.241f447ef8e7@nixpkgs.nixlore.dev>
References: <339385@nixpkgs.nixlore.dev> <339385.patch.241f447ef8e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339385#discussion_r1742920232
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aiken/package.nix b/pkgs/by-name/ai/aiken/package.nix
> @@ -10,16 +10,16 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "aiken";
> -  version = "1.0.29-alpha"; # all releases are 'alpha'
> +  version = "1.1.0"; # all releases are 'alpha'

Closing this to re-open with comment removed as I cannot force push to this branch
