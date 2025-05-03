From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Sat, 03 May 2025 08:22:25 +0000
Message-ID: <401753.rc2072348930@nixpkgs.nixlore.dev>
In-Reply-To: <401753.rc2072044960@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.rc2072044960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r2072348930
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    swig
> +  ];
> +
> +  doCheck = true;
> +
> +  nativeCheckInputs = [ python3 ];
> +
> +  checkInputs = [ gtest ];

done
