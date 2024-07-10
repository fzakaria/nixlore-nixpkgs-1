From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surfer: init at v0.2.0
Date: Wed, 10 Jul 2024 20:48:14 +0000
Message-ID: <324637.rc1672970272@nixpkgs.nixlore.dev>
In-Reply-To: <324637.rc1667496082@nixpkgs.nixlore.dev>
References: <324637@nixpkgs.nixlore.dev> <324637.rc1667496082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324637#discussion_r1672970272
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surfer/package.nix b/pkgs/by-name/su/surfer/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    stdenv.cc.cc.libgcc
> +  ];
> +
> +  runtimeDependencies = [
> +    openssl
> +    wayland
> +    libxkbcommon
> +    libGL

this can be resolved now. please see my newer comments
