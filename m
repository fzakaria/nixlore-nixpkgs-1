From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pa-notify: init at 1.5.0
Date: Mon, 12 Feb 2024 17:28:32 +0000
Message-ID: <284867.rc1486532032@nixpkgs.nixlore.dev>
In-Reply-To: <284867.rc1470550657@nixpkgs.nixlore.dev>
References: <284867@nixpkgs.nixlore.dev> <284867.rc1470550657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284867#discussion_r1486532032
X-GitHub-Login: dotlambda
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

Where? `.dev` only includes stuff used at build time.
