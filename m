From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Wed, 05 Mar 2025 14:00:08 +0000
Message-ID: <367695.rc1981463579@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.4d2c7ad003e9@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.4d2c7ad003e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1981463579
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/mscclpp/default.nix b/pkgs/development/rocm-modules/6/mscclpp/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    "-DFETCHCONTENT_TRY_FIND_PACKAGE_MODE=ALWAYS"
> +    "-DFETCHCONTENT_SOURCE_DIR_JSON=${nlohmann_json.src}"
> +  ];
> +  env.ROCM_PATH = clr;
> +  src = fetchFromGitHub {
> +    owner = "microsoft";
> +    repo = "mscclpp";
> +    rev = "ee75caf365a27b9ab7521cfdda220b55429e5c37";

https://github.com/microsoft/mscclpp/releases/tag/v0.5.2 or version is off

Also src should be placed after version
