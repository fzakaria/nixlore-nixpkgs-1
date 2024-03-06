From: "dakota-doordash" <dakota-doordash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-tools: pin go to 1.22
Date: Wed, 06 Mar 2024 18:48:05 +0000
Message-ID: <293629.rc1514986898@nixpkgs.nixlore.dev>
In-Reply-To: <293629.rc1513881912@nixpkgs.nixlore.dev>
References: <293629@nixpkgs.nixlore.dev> <293629.rc1513881912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293629#discussion_r1514986898
X-GitHub-Login: dakota-doordash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-tools/default.nix b/pkgs/development/tools/go-tools/default.nix
> @@ -1,9 +1,9 @@
> -{ buildGoModule
> +{ buildGo122Module

Thanks! Switched to the all-packages override method: https://github.com/NixOS/nixpkgs/pull/293629/commits/9b019e4dd465bb9f9e68371687fe66e4de9fe0bb.
