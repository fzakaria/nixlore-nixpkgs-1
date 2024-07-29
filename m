From: "allout58" <allout58@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ersatztv: init at 0.8.7-beta; nixos/ersatztv init module
Date: Mon, 29 Jul 2024 00:26:07 +0000
Message-ID: <330706.rc1694384557@nixpkgs.nixlore.dev>
In-Reply-To: <330706.rc1694354950@nixpkgs.nixlore.dev>
References: <330706@nixpkgs.nixlore.dev> <330706.rc1694354950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330706#discussion_r1694384557
X-GitHub-Login: allout58
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/ersatztv/package.nix b/pkgs/by-name/er/ersatztv/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ErsatzTV";
> +    repo = "ErsatzTV";
> +    rev = "v${version}";
> +    sha256 = "sha256-G3yw9aYZABEyghCddpAoO71wrjVbWiVJALEMZSbr2Lg=";
> +  };
> +
> +  propagatedBuildInputs = [ sqlite ];

I'm not sure. I based this off the jellyfin package, and I know ErsatzTV uses SQLite too, so I left it in. I'm not super familiar with building in Nix, what exactly does propagating it do?
