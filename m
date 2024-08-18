From: "ryanccn" <ryanccn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nrr: enable LTO by default
Date: Sun, 18 Aug 2024 10:11:06 +0000
Message-ID: <334578.rc1720942214@nixpkgs.nixlore.dev>
In-Reply-To: <334578.rc1720848320@nixpkgs.nixlore.dev>
References: <334578@nixpkgs.nixlore.dev> <334578.rc1720848320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334578#discussion_r1720942214
X-GitHub-Login: ryanccn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nr/nrr/package.nix b/pkgs/by-name/nr/nrr/package.nix
> @@ -5,12 +5,14 @@
>  , darwin
>  , pkg-config
>  , libiconv
> +, lto ? true

Renamed the option to `enableLTO`, thanks for the heads up!
