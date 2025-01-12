From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zipline: init module
Date: Sun, 12 Jan 2025 17:12:14 +0000
Message-ID: <370878.rc1912494872@nixpkgs.nixlore.dev>
In-Reply-To: <370878.rc1912487065@nixpkgs.nixlore.dev>
References: <370878@nixpkgs.nixlore.dev> <370878.rc1912487065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370878#discussion_r1912494872
X-GitHub-Login: Defelo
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

Added a comment
