From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] objdiff: init at 2.0.0
Date: Wed, 11 Sep 2024 13:34:06 +0000
Message-ID: <335478.rc1754559486@nixpkgs.nixlore.dev>
In-Reply-To: <335478.rc1753540178@nixpkgs.nixlore.dev>
References: <335478@nixpkgs.nixlore.dev> <335478.rc1753540178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335478#discussion_r1754559486
X-GitHub-Login: roblabla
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

I'd rather keep it as-is, to minimize differences with upstream. I'll take care of changing it as things get updated, it's not a huge hassle.
