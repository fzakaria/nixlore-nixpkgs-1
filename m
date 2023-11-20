From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newsraft: init at 0.21
Date: Mon, 20 Nov 2023 20:29:28 +0000
Message-ID: <268804.rc1399716730@nixpkgs.nixlore.dev>
In-Reply-To: <268804.rc1399716005@nixpkgs.nixlore.dev>
References: <268804@nixpkgs.nixlore.dev> <268804.rc1399716005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268804#discussion_r1399716730
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/newsraft/package.nix b/pkgs/by-name/ne/newsraft/package.nix
> @@ -0,0 +1,33 @@
> +{ lib
> +, stdenv
> +, fetchFromGitea
> +, pkg-config
> +, curl, expat, gumbo, ncurses, sqlite, yajl

These are minor nitpicks, but I feel you should know the general style of nixpkgs contributions, considering this is your first pr.
