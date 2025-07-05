From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloud-ddns: init package and module
Date: Sat, 05 Jul 2025 18:32:17 +0000
Message-ID: <422757.rc2187561816@nixpkgs.nixlore.dev>
In-Reply-To: <422757.patch.d778918ada18@nixpkgs.nixlore.dev>
References: <422757@nixpkgs.nixlore.dev> <422757.patch.d778918ada18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422757#discussion_r2187561816
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloud-ddns/package.nix b/pkgs/by-name/cl/cloud-ddns/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = "cloud-ddns";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-4JGSWaEHeFRHBkGBOEefsdiLgql4zff1lZvzMsc8xg0=";
> +  };
> +
> +  vendorHash = "sha256-gD766ZPFJ9km3udSAB8TtmDk/J8OMd0863bvHqalMFo=";
> +
> +  subPackages = [ "." ];

```suggestion
```
Also not necessary, since the repo has no subpackages
