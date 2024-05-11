From: "wangxiaoerYah" <wangxiaoerYah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halo: init at 2.15.1
Date: Sat, 11 May 2024 02:12:50 +0000
Message-ID: <310156.rc1597331539@nixpkgs.nixlore.dev>
In-Reply-To: <310156.rc1596658390@nixpkgs.nixlore.dev>
References: <310156@nixpkgs.nixlore.dev> <310156.rc1596658390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310156#discussion_r1597331539
X-GitHub-Login: wangxiaoerYah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/halo/package.nix b/pkgs/by-name/ha/halo/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +    temurin-jre-bin
> +  ];
> +
> +  dontPatch = true;

ok.
