From: "jaki161" <jaki161@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious-router: init at 1.1
Date: Tue, 12 Mar 2024 17:25:54 +0000
Message-ID: <291384.rc1521861968@nixpkgs.nixlore.dev>
In-Reply-To: <291384.rc1513192617@nixpkgs.nixlore.dev>
References: <291384@nixpkgs.nixlore.dev> <291384.rc1513192617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291384#discussion_r1521861968
X-GitHub-Login: jaki161
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/invidious-router/package.nix b/pkgs/by-name/in/invidious-router/package.nix
> @@ -0,0 +1,27 @@
> +{ lib, buildGo122Module, fetchFromGitLab }:
> +let
> +  pname = "invidious-router";
> +  version = "1.0";

I changed that
