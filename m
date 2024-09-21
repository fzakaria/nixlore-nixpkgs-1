From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gle:_3.1.0_=E2=86=92_3.1.2?=
Date: Sat, 21 Sep 2024 08:21:06 +0000
Message-ID: <343448.rc1769508721@nixpkgs.nixlore.dev>
In-Reply-To: <343448.patch.3c28377e51cf@nixpkgs.nixlore.dev>
References: <343448@nixpkgs.nixlore.dev> <343448.patch.3c28377e51cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343448#discussion_r1769508721
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gle/default.nix b/pkgs/development/libraries/gle/default.nix
> @@ -27,12 +28,15 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "linas";
> +    repo = "glextrusion";
> +    rev = "refs/tags/${pname}-${version}";
> +    sha256 = "sha256-yvCu0EOwxOMN6upeHX+C2sIz1YVjjB/320g+Mf24S6g=";
>    };

Why move src down? Usually it goes before inputs.
