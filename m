From: "joshprk" <joshprk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonkdl: init at 1.0.0
Date: Thu, 03 Jul 2025 08:28:26 +0000
Message-ID: <421988.rc2182185098@nixpkgs.nixlore.dev>
In-Reply-To: <421988.rc2182181603@nixpkgs.nixlore.dev>
References: <421988@nixpkgs.nixlore.dev> <421988.rc2182181603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421988#discussion_r2182185098
X-GitHub-Login: joshprk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsonkdl/package.nix b/pkgs/by-name/js/jsonkdl/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "1.0.0";
> +
> +  src = fetchCrate {
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-4k6gwThkS9OfdM412Mi/Scv+4wIKIXuCA5lVuJ7IRiY=";
> +  };
> +
> +  useFetchCargoVendor = true;

Thanks for the heads up!
