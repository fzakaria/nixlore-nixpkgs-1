From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glider: init at 0.16.3
Date: Fri, 15 Mar 2024 05:35:14 +0000
Message-ID: <295219.rc1525779973@nixpkgs.nixlore.dev>
In-Reply-To: <295219.rc1525612592@nixpkgs.nixlore.dev>
References: <295219@nixpkgs.nixlore.dev> <295219.rc1525612592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295219#discussion_r1525779973
X-GitHub-Login: oluceps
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

I think this may not be a problem, https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20rec%7B&type=code . The formatter I use is nixpkgs-fmt.
