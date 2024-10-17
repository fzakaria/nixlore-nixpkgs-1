From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simple64: init at 2024.09.1; simple64-netplay-server: init at 2024.06.1
Date: Thu, 17 Oct 2024 14:20:49 +0000
Message-ID: <301287.rc1804884776@nixpkgs.nixlore.dev>
In-Reply-To: <301287.rc1804878974@nixpkgs.nixlore.dev>
References: <301287@nixpkgs.nixlore.dev> <301287.rc1804878974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301287#discussion_r1804884776
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simple64-netplay-server/package.nix b/pkgs/by-name/si/simple64-netplay-server/package.nix
> @@ -0,0 +1,27 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule rec {

I think you can just read the documentation. https://nixos.org/manual/nixpkgs/unstable/#ssec-go-legacy
