From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stravaweblib: init at 0.0.8
Date: Sun, 27 Oct 2024 12:32:47 +0000
Message-ID: <350041.rc1818079498@nixpkgs.nixlore.dev>
In-Reply-To: <350041.rc1818077916@nixpkgs.nixlore.dev>
References: <350041@nixpkgs.nixlore.dev> <350041.rc1818077916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350041#discussion_r1818079498
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stravaweblib/default.nix b/pkgs/development/python-modules/stravaweblib/default.nix
> @@ -0,0 +1,45 @@
> +{
> +  lib,
> +  arrow,

Fixed in f12a3771ac27

Thanks for the tip about nixd :) Maybe we should have a CI check testing such cases?
