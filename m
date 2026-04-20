From: "taylorhoward92" <taylorhoward92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Mon, 20 Apr 2026 11:02:58 +0000
Message-ID: <401753.rc3110144082@nixpkgs.nixlore.dev>
In-Reply-To: <401753.patch.1b9d9e1cfc37@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.patch.1b9d9e1cfc37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r3110144082
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
> @@ -21,41 +22,45 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  nativeCheckInputs = [ python3 ];
> -
>    doCheck = true;
>  
> -  # Extract the version by matching the tag's prefix.
> -  passthru.updateScript = nix-update-script {
> -    extraArgs = [ "--version-regex=${versionPrefix}_([\\d\\.]+)" ];

Why are you removing this?
