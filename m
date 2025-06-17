From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fediwall: init at 0.4.0
Date: Tue, 17 Jun 2025 17:12:03 +0000
Message-ID: <413666.rc2152774028@nixpkgs.nixlore.dev>
In-Reply-To: <413666.patch.af56f66ea846@nixpkgs.nixlore.dev>
References: <413666@nixpkgs.nixlore.dev> <413666.patch.af56f66ea846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413666#discussion_r2152774028
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fediwall-unwrapped/package.nix b/pkgs/by-name/fe/fediwall-unwrapped/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  makeBinaryWrapper,
> +  nodejs,

unused arguments (also stdenv), please remove
