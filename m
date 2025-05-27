From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init at unstable-2025-04-26
Date: Tue, 27 May 2025 21:58:15 +0000
Message-ID: <402112.rc2110366385@nixpkgs.nixlore.dev>
In-Reply-To: <402112.rc2109498376@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev> <402112.rc2109498376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112#discussion_r2110366385
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +        path = pkg;
> +      }) customNodes
> +    )
> +  );
> +in
> +stdenv.mkDerivation rec {
> +  pname = "comfyui";
> +  version = "0-unstable-2025-04-26";

No super strong reason. I figured it made sense to use the latest version (of course, this version is out of date now)
