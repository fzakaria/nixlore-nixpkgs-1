From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Tue, 27 May 2025 15:07:27 +0000
Message-ID: <401753.rc2109460805@nixpkgs.nixlore.dev>
In-Reply-To: <401753.rc2108914417@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.rc2108914417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r2109460805
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +    ]
> +    ++ lib.optionals enablePython [
> +      "-DPYTHON_EXECUTABLE=${python3Packages.python}/bin/python"
> +      "-DPython3_EXECUTABLE=${python3Packages.python}/bin/python"
> +    ]
> +    ++ lib.optionals (!enablePython) [
> +      "-DSKIP_PYBIND11=ON"
> +    ];

done
