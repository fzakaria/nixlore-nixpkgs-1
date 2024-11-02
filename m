From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baidupcs-go: init at 3.9.5
Date: Sat, 02 Nov 2024 04:41:10 +0000
Message-ID: <312973.rc1826478754@nixpkgs.nixlore.dev>
In-Reply-To: <312973.rc1826475616@nixpkgs.nixlore.dev>
References: <312973@nixpkgs.nixlore.dev> <312973.rc1826475616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312973#discussion_r1826478754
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

Then please add versionCheckHook so we can make sure it can at least run
