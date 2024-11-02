From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baidupcs-go: init at 3.9.5
Date: Sat, 02 Nov 2024 04:23:56 +0000
Message-ID: <312973.rc1826475616@nixpkgs.nixlore.dev>
In-Reply-To: <312973.patch.85ac13b7ef8e@nixpkgs.nixlore.dev>
References: <312973@nixpkgs.nixlore.dev> <312973.patch.85ac13b7ef8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312973#discussion_r1826475616
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/baidupcs-go/package.nix b/pkgs/by-name/ba/baidupcs-go/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "qjfoidnh";
> +    repo = "BaiduPCS-Go";
> +    rev = "v${version}";
> +    hash = "sha256-zNodRQzflOOB3hAeq4KbjRFlHQwknVy+4ucipUcoufY=";
> +  };
> +
> +  vendorHash = "sha256-msTlXtidxLTe3xjxTOWCqx/epFT0XPdwGPantDJUGpc=";
> +  doCheck = false;

Requires network? It may be possible to only disable some of them, see https://nixos.org/manual/nixpkgs/unstable/#ssec-skip-go-tests. Also it would be good to add https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook.
