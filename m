From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fyne: init at 2.5.0
Date: Wed, 10 Apr 2024 14:39:48 +0000
Message-ID: <303010.rc1559572052@nixpkgs.nixlore.dev>
In-Reply-To: <303010.rc1558882681@nixpkgs.nixlore.dev>
References: <303010@nixpkgs.nixlore.dev> <303010.rc1558882681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303010#discussion_r1559572052
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fy/fyne/package.nix b/pkgs/by-name/fy/fyne/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  libXi,
> +  libXrandr,
> +  libXxf86vm,
> +  pkg-config,
> +}:
> +
> +let
> +  version = "2.4.4";

Instead of using the `let version ...` here? Sure, I can do that.
