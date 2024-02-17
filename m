From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrounge-ntfs: init at 0.9
Date: Sat, 17 Feb 2024 12:07:20 +0000
Message-ID: <288039.rc1493323613@nixpkgs.nixlore.dev>
In-Reply-To: <288039.patch.96294a048d99@nixpkgs.nixlore.dev>
References: <288039@nixpkgs.nixlore.dev> <288039.patch.96294a048d99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288039#discussion_r1493323613
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scrounge-ntfs/package.nix b/pkgs/by-name/sc/scrounge-ntfs/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "0.9";
> +
> +  src = fetchurl {
> +    url = "http://thewalter.net/stef/software/scrounge/scrounge-ntfs-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-HYrMIMTRPmgAac/vaZ1jaUFchyAl5B0quxgHH0DHJ84=";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];

there is already a configure script so the build will work without this. is there a reason you're adding this hook?
