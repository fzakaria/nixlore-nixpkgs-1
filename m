From: "wangxiaoerYah" <wangxiaoerYah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halo: init at 2.15.1
Date: Wed, 08 May 2024 18:05:50 +0000
Message-ID: <310156.rc1594441856@nixpkgs.nixlore.dev>
In-Reply-To: <310156.rc1594436424@nixpkgs.nixlore.dev>
References: <310156@nixpkgs.nixlore.dev> <310156.rc1594436424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310156#discussion_r1594441856
X-GitHub-Login: wangxiaoerYah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/halo/package.nix b/pkgs/by-name/ha/halo/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    temurin-jre-bin
> +  ];
> +
> +  dontPatch = true;
> +  dontBuild = true;
> +  dontConfigure = true;
> +  dontPatchELF = true;
> +  noAuditTmpdir = true;

Change it immediately. It was originally to reduce the build steps and speed up debugging.
