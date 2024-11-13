From: "kevinrudde" <kevinrudde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt: 0.67.9 -> 0.68.7
Date: Wed, 13 Nov 2024 02:03:52 +0000
Message-ID: <353981.rc1839234803@nixpkgs.nixlore.dev>
In-Reply-To: <353981.rc1834405738@nixpkgs.nixlore.dev>
References: <353981@nixpkgs.nixlore.dev> <353981.rc1834405738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353981#discussion_r1839234803
X-GitHub-Login: kevinrudde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terragrunt/package.nix b/pkgs/by-name/te/terragrunt/package.nix
> @@ -1,18 +1,18 @@
> [...]
> -, buildGoModule
> +, buildGo123Module
>  , fetchFromGitHub
>  , go-mockery
>  }:
>  
> -buildGoModule rec {
> +buildGo123Module rec {

I changed it, didn't know that it was the default now 😄
