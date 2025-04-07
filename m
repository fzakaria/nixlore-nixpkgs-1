From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pros-cli: init at 3.5.5
Date: Mon, 07 Apr 2025 16:04:42 +0000
Message-ID: <396371.rc2031567900@nixpkgs.nixlore.dev>
In-Reply-To: <396371.patch.48f96713ce61@nixpkgs.nixlore.dev>
References: <396371@nixpkgs.nixlore.dev> <396371.patch.48f96713ce61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396371#discussion_r2031567900
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/pros-cli/package.nix b/pkgs/by-name/pr/pros-cli/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    gcc-arm-embedded
> +  ];
> +  src = fetchFromGitHub {
> +    owner = "purduesigbots";
> +    repo = "pros-cli";
> +    tag = version;
> +    hash = "sha256-Lw3NJaFmJFt0g3N+jgmGLG5AMeMB4Tqk3d4mPPWvC/c=";
> +  };

generally the order of things goes pname/version, src, deps, check stuff, then meta, It would be good to rearrange this package to use that order b/c it's what other packages use. Also adding an empty line between each section would make it a lot more readable.
