From: "paulsmith" <paulsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pushup: init at 0.2
Date: Sat, 23 Dec 2023 04:29:07 +0000
Message-ID: <276158.rc1435471192@nixpkgs.nixlore.dev>
In-Reply-To: <276158.rc1435454474@nixpkgs.nixlore.dev>
References: <276158@nixpkgs.nixlore.dev> <276158.rc1435454474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276158#discussion_r1435471192
X-GitHub-Login: paulsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pushup/package.nix b/pkgs/by-name/pu/pushup/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-9ENXeVON2/Bt8oXnyVw+Vl0bPVPP7iFSyhxwc091ZIs=";
> +  };
> +
> +  vendorHash = null;
> +  subPackages = ".";
> +  CGO_ENABLED = 0;

Pushup does not use CGO so it's common to disable it explicitly for builds.
