From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-tools: pin go to 1.22
Date: Wed, 06 Mar 2024 06:22:48 +0000
Message-ID: <293629.rc1513881912@nixpkgs.nixlore.dev>
In-Reply-To: <293629@nixpkgs.nixlore.dev>
References: <293629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293629#discussion_r1513881912
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-tools/default.nix b/pkgs/development/tools/go-tools/default.nix
> @@ -1,9 +1,9 @@
> -{ buildGoModule
> +{ buildGo122Module

it is preferred way to override those in all-packages.nix

https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults
