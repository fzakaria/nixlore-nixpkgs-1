From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.cadwyn: init at 5.4.4
Date: Sat, 09 Aug 2025 15:23:42 +0000
Message-ID: <393351.rc2264819985@nixpkgs.nixlore.dev>
In-Reply-To: <393351.patch.aafb6e2c8d3a@nixpkgs.nixlore.dev>
References: <393351@nixpkgs.nixlore.dev> <393351.patch.aafb6e2c8d3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393351#discussion_r2264819985
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cadwyn/default.nix b/pkgs/development/python-modules/cadwyn/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    repo = "cadwyn";
> +    tag = version;
> +    hash = "sha256-u5TNk0sATdTIEvM0Ri5U+o7/3gCG5Y+BTp3GGuBQAvE=";
> +  };
> +
> +  build-system = [ hatchling ];
> +
> +  nativeBuildInputs = [ pytestCheckHook ];

This needs to go in nativeCheckInputs
