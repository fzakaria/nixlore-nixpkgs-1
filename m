From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.manimgl: 1.7.2
Date: Tue, 29 Apr 2025 15:41:05 +0000
Message-ID: <389779.rc2066853312@nixpkgs.nixlore.dev>
In-Reply-To: <389779.rc2066699812@nixpkgs.nixlore.dev>
References: <389779@nixpkgs.nixlore.dev> <389779.rc2066699812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389779#discussion_r2066853312
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manimgl/default.nix b/pkgs/development/python-modules/manimgl/default.nix
> @@ -0,0 +1,248 @@
> [...]
> +      ffmpeg
> +      manim-tinytex
> +    ])
> +  ];
> +
> +  doCheck = false;
> +
> +  versionCheckProgramArg = [ "-v" ];

Why are tests (python tests I guess) being run if `nativeCheckInputs` does not comprse `pytest[CheckHook]`.
