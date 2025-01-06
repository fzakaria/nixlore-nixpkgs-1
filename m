From: "starsep" <starsep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entropy: init at 1.0.7
Date: Mon, 06 Jan 2025 08:51:40 +0000
Message-ID: <317517.rc1903861552@nixpkgs.nixlore.dev>
In-Reply-To: <317517.rc1845545163@nixpkgs.nixlore.dev>
References: <317517@nixpkgs.nixlore.dev> <317517.rc1845545163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317517#discussion_r1903861552
X-GitHub-Login: starsep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/entropy/package.nix b/pkgs/by-name/en/entropy/package.nix
> @@ -0,0 +1,25 @@
> +{ lib
> +, buildGoModule

Reformatted using `nixfmt`
