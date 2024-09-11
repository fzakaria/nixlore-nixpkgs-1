From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] objdiff: init at 2.0.0
Date: Wed, 11 Sep 2024 08:14:24 +0000
Message-ID: <335478.rc1753540178@nixpkgs.nixlore.dev>
In-Reply-To: <335478.patch.2341ddd64038@nixpkgs.nixlore.dev>
References: <335478@nixpkgs.nixlore.dev> <335478.patch.2341ddd64038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335478#discussion_r1753540178
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objdiff/package.nix b/pkgs/by-name/ob/objdiff/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  libX11,
> +  libXcursor,
> +  libXi,
> +  zenity,
> +}:
> +let
> +  version = "2.0.0";
> +  commit = "3846a7d315a9d1e3ffaf3f917345ffb225b1b400";

I would recommend to just mock this with an obvious fake value to make updates easier and less a chore.
