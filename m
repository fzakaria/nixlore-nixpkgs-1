From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-mirror: init at 0.5.4
Date: Fri, 05 Jan 2024 15:00:29 +0000
Message-ID: <278162.rc1442981364@nixpkgs.nixlore.dev>
In-Reply-To: <278162.patch.c6e364758ca4@nixpkgs.nixlore.dev>
References: <278162@nixpkgs.nixlore.dev> <278162.patch.c6e364758ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278162#discussion_r1442981364
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apt-mirror/package.nix b/pkgs/by-name/ap/apt-mirror/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-GNsyXP/O56Y+8QhoSfMm+ig5lK/K3Cm085jxRt9ZRmI=";
> +  };
> +
> +  nativeBuildInputs = [ perl ];
> +
> +  makeFlags = ["DESTDIR=$(out)" "PREFIX=''"];
> +
> +  postInstall = ''

```suggestion
  postPatch = ''
```
