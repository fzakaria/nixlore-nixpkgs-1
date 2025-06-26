From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] picocrypt-cli: 2.10 -> 1.48
Date: Thu, 26 Jun 2025 12:51:35 +0000
Message-ID: <420161.rc2168998023@nixpkgs.nixlore.dev>
In-Reply-To: <420161.rc2168981699@nixpkgs.nixlore.dev>
References: <420161@nixpkgs.nixlore.dev> <420161.rc2168981699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420161#discussion_r2168998023
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picocrypt-cli/package.nix b/pkgs/by-name/pi/picocrypt-cli/package.nix
> @@ -4,19 +4,19 @@
>    fetchFromGitHub,
>  }:
>  
> -buildGoModule rec {
> +buildGoModule (finalAttrs: {
>    pname = "picocrypt-cli";
> -  version = "2.10";
> +  version = "1.48";

Yeah, pretty suspicious for a encryption tool though 🤔. Hope it doesn't change again.
