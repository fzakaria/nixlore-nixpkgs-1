From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basalt-monado: init at 0-unstable-2024-06-21
Date: Wed, 14 Aug 2024 12:30:45 +0000
Message-ID: <295107.rc1716839929@nixpkgs.nixlore.dev>
In-Reply-To: <295107.patch.f3d063820018@nixpkgs.nixlore.dev>
References: <295107@nixpkgs.nixlore.dev> <295107.patch.f3d063820018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295107#discussion_r1716839929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basalt-monado/package.nix b/pkgs/by-name/ba/basalt-monado/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  postUnpack = ''
> +    rm -r source/thirdparty/basalt-headers
> +    ln -s ${finalAttrs.headers-src} source/thirdparty/basalt-headers
> +  '';
> +
> +  patches = [
> +    ./fixed-cmakes.patch
> +    ./remove-ros.patch

That patch doesn't apply
