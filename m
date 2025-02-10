From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylibrespot-java: init at 0.1.1
Date: Mon, 10 Feb 2025 16:43:21 +0000
Message-ID: <380791.rc1949497342@nixpkgs.nixlore.dev>
In-Reply-To: <380791.patch.bfa83fd383c8@nixpkgs.nixlore.dev>
References: <380791@nixpkgs.nixlore.dev> <380791.patch.bfa83fd383c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380791#discussion_r1949497342
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylibrespot-java/default.nix b/pkgs/development/python-modules/pylibrespot-java/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "uvjustin";
> +    repo = "pylibrespot-java";
> +    tag = "v${version}";
> +    hash = "sha256-aPmyYsO8yBrlPEQXOGNjZvuO8QZr13SOH09gqjW4WPA=";
> +  };
> +
> +  buildInputs = [ ];

Empty `buildInputs` can be removed.
