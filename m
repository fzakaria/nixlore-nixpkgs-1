From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aseprite: 1.3.7 -> 1.3.13
Date: Mon, 26 May 2025 08:55:59 +0000
Message-ID: <377614.rc2106876825@nixpkgs.nixlore.dev>
In-Reply-To: <377614.rc2104030638@nixpkgs.nixlore.dev>
References: <377614@nixpkgs.nixlore.dev> <377614.rc2104030638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377614#discussion_r2106876825
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
> @@ -33,15 +33,37 @@
> [...]
> +      owner = "aseprite";
> +      repo = "strings";
> +      rev = "7b0af61dec1d98242d7eb2e9cab835d442d21235";
> +      hash = "sha256-8OwwHCFP55pwLjk5O+a36hDZf9uX3P7cNliJM5SZdAg=";
> +    })
> +  ];
> +
> +  sourceRoot = "aseprite-source";

Ok, apparently it doesn't work with `src.name`. This is probably because we are using multiple `srcs`.
