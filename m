From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaidan: 0.11.0 -> 0.12.2
Date: Sat, 12 Jul 2025 03:13:49 +0000
Message-ID: <424425.rc2202270644@nixpkgs.nixlore.dev>
In-Reply-To: <424425.patch.36361138abfe@nixpkgs.nixlore.dev>
References: <424425@nixpkgs.nixlore.dev> <424425.patch.36361138abfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424425#discussion_r2202270644
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kquickimageedit/default.nix b/pkgs/development/libraries/kquickimageedit/default.nix
> @@ -3,35 +3,39 @@
> [...]
> +    hash = "sha256-8TJBg42E9lNbLpihjtc5Z/drmmSGQmic8yO45yxSNQ4=";
>    };
>  
> -  nativeBuildInputs = [ extra-cmake-modules ];
> +  nativeBuildInputs = [
> +    extra-cmake-modules
> +  ];
> +

Revert this, it's unnecessary.
