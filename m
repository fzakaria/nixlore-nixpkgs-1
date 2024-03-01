From: "RoseHobgoblin" <RoseHobgoblin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-rose-pine: init at 0-unstable-2024-03-01
Date: Fri, 01 Mar 2024 04:29:51 +0000
Message-ID: <292491.rc1508466723@nixpkgs.nixlore.dev>
In-Reply-To: <292491.rc1508465140@nixpkgs.nixlore.dev>
References: <292491@nixpkgs.nixlore.dev> <292491.rc1508465140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292491#discussion_r1508466723
X-GitHub-Login: RoseHobgoblin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-rose-pine/package.nix b/pkgs/by-name/fc/fcitx5-rose-pine/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "fcitx5-rose-pine";
> +  version = "0-unstable-2024-03-01";
> +  
> +  src = fetchFromGitHub {
> +    owner = "rose-pine";
> +    repo = "fcitx5";
> +    rev = "148de09929c2e2f948376bb23bc25d72006403bc";
> +    hash = "0gywb8ykb2j3zyr20w1mc3f5xfw2aw4v9b821d55w36ja753k52a";

I don't even know what that means
