From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.pvr-vdr-vnsi: init at 20.4.1
Date: Mon, 08 Jan 2024 22:39:51 +0000
Message-ID: <278688.rc1445430132@nixpkgs.nixlore.dev>
In-Reply-To: <278688.patch.9d594179ad78@nixpkgs.nixlore.dev>
References: <278688@nixpkgs.nixlore.dev> <278688.patch.9d594179ad78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278688#discussion_r1445430132
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/pvr-vdr-vnsi/default.nix b/pkgs/applications/video/kodi/addons/pvr-vdr-vnsi/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "kodi-pvr";
> +    repo = "pvr.vdr.vnsi";
> +    rev = "${version}-${rel}";
> +    sha256 = "sha256-QooWK+LwlN5RAISjAQ2YiyDAjQQMzod8fFXpI0ll+hc=";
> +  };
> +
> +extraBuildInputs = [ libGL ];

code you please indent the line
