From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doxygen: 1.9.8 -> 1.10.0
Date: Mon, 15 Jan 2024 16:47:09 +0000
Message-ID: <276748.rc1452592240@nixpkgs.nixlore.dev>
In-Reply-To: <276748.patch.0569a9280356@nixpkgs.nixlore.dev>
References: <276748@nixpkgs.nixlore.dev> <276748.patch.0569a9280356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276748#discussion_r1452592240
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/doxygen/default.nix b/pkgs/development/tools/documentation/doxygen/default.nix
> @@ -8,18 +8,18 @@
>  , qt5
>  , CoreServices
>  , libiconv
> -, withSqlite ? true, sqlite
> +, sqlite

Since this was the default and it was apparently not disabled anywhere in nixpkgs this is probably fine
