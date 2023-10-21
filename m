From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] namespace-cli: init at 0.0.301
Date: Sat, 21 Oct 2023 06:02:37 +0000
Message-ID: <261267.rc1367671866@nixpkgs.nixlore.dev>
In-Reply-To: <261267.rc1367516814@nixpkgs.nixlore.dev>
References: <261267@nixpkgs.nixlore.dev> <261267.rc1367516814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261267#discussion_r1367671866
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/namespace-cli/package.nix b/pkgs/by-name/na/namespace-cli/package.nix
> @@ -0,0 +1,36 @@
> +{ lib
> +, fetchFromGitHub
> +, buildGoModule
> +, testers

thanks @pbsds, I've updated :)
