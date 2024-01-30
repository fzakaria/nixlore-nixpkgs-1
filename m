From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pa-notify: init at 1.5.0
Date: Tue, 30 Jan 2024 08:27:10 +0000
Message-ID: <284867.rc1470761325@nixpkgs.nixlore.dev>
In-Reply-To: <284867.rc1470550657@nixpkgs.nixlore.dev>
References: <284867@nixpkgs.nixlore.dev> <284867.rc1470550657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284867#discussion_r1470761325
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pa-notify/package.nix b/pkgs/by-name/pa/pa-notify/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  buildInputs = [
> +    extra-cmake-modules
> +    glib.dev

Just out of curiosity, could I ask why? It seems to be used in the source.
