From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird: 0.29.0 -> 0.29.2
Date: Fri, 20 Sep 2024 09:23:35 +0000
Message-ID: <341978.rc1768280029@nixpkgs.nixlore.dev>
In-Reply-To: <341978.rc1768243732@nixpkgs.nixlore.dev>
References: <341978@nixpkgs.nixlore.dev> <341978.rc1768243732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341978#discussion_r1768280029
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netbird/default.nix b/pkgs/tools/networking/netbird/default.nix
> @@ -2,7 +2,7 @@
>  , lib
>  , nixosTests
>  , nix-update-script
> -, buildGoModule
> +, buildGo123Module

Good to know, thank you! :)
