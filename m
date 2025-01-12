From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zipline: init module
Date: Sun, 12 Jan 2025 16:26:35 +0000
Message-ID: <370878.rc1912487065@nixpkgs.nixlore.dev>
In-Reply-To: <370878.patch.c48390017c1f@nixpkgs.nixlore.dev>
References: <370878@nixpkgs.nixlore.dev> <370878.patch.c48390017c1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370878#discussion_r1912487065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zipline/package.nix b/pkgs/by-name/zi/zipline/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "diced";
> +    repo = "zipline";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-sogsPx6vh+1+ew9o3/0B4yU9I/Gllo9XLJqvMvGZ89Q=";
> +  };
> +
> +  patches = [ ./prisma6.patch ];

What's the source of this patch?
