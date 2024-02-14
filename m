From: "jcmuller" <jcmuller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pa-notify: init at 1.5.0
Date: Wed, 14 Feb 2024 22:47:45 +0000
Message-ID: <284867.rc1490158216@nixpkgs.nixlore.dev>
In-Reply-To: <284867.rc1487130476@nixpkgs.nixlore.dev>
References: <284867@nixpkgs.nixlore.dev> <284867.rc1487130476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284867#discussion_r1490158216
X-GitHub-Login: jcmuller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pa-notify/package.nix b/pkgs/by-name/pa/pa-notify/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    extra-cmake-modules
> +    glib
> +    pkg-config
> +    util-linux

Uhm, interesting. When I was first building this I needed it, but I cannot remember why. The package is now building fine without it. Thanks for flagging.
