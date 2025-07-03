From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonkdl: init at 1.0.0
Date: Thu, 03 Jul 2025 08:26:36 +0000
Message-ID: <421988.rc2182181603@nixpkgs.nixlore.dev>
In-Reply-To: <421988.patch.1f73ec293411@nixpkgs.nixlore.dev>
References: <421988@nixpkgs.nixlore.dev> <421988.patch.1f73ec293411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421988#discussion_r2182181603
X-GitHub-Login: acid-bong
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

```suggestion
```
It's already a default setting, it was only necessary for backports to 24.11, which has reached EOL.
