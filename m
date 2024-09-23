From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quakejs: init at 0-unstable-2019-03-26
Date: Mon, 23 Sep 2024 09:17:37 +0000
Message-ID: <338177.rc1771036873@nixpkgs.nixlore.dev>
In-Reply-To: <338177.patch.b350f58b67a9@nixpkgs.nixlore.dev>
References: <338177@nixpkgs.nixlore.dev> <338177.patch.b350f58b67a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338177#discussion_r1771036873
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quakejs/package.nix b/pkgs/by-name/qu/quakejs/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +      name = "fix_repak_js_compatibility.patch";
> +    })
> +
> +  ];
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +    nodejs

I don't think we need that here, do we?
