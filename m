From: "loco-choco" <loco-choco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basalt-monado: init at 0-unstable-2024-06-21
Date: Thu, 09 May 2024 01:21:05 +0000
Message-ID: <295107.rc1594857122@nixpkgs.nixlore.dev>
In-Reply-To: <295107.rc1594277414@nixpkgs.nixlore.dev>
References: <295107@nixpkgs.nixlore.dev> <295107.rc1594277414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295107#discussion_r1594857122
X-GitHub-Login: loco-choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basalt-monado/package.nix b/pkgs/by-name/ba/basalt-monado/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    sophus
> +    cereal
> +    freeglut
> +    glew
> +    libGL
> +    opencv
> +    finalAttrs.pangolin_0_6
> +  ];

Should be fixed now.
