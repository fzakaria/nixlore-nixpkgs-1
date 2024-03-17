From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glider: init at 0.16.3
Date: Sun, 17 Mar 2024 17:59:42 +0000
Message-ID: <295219.rc1527573334@nixpkgs.nixlore.dev>
In-Reply-To: <295219.rc1525612592@nixpkgs.nixlore.dev>
References: <295219@nixpkgs.nixlore.dev> <295219.rc1525612592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295219#discussion_r1527573334
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glider/package.nix b/pkgs/by-name/gl/glider/package.nix
> @@ -0,0 +1,36 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +}:
> +buildGoModule rec{

hmm, i don't think there is yet, oops.
