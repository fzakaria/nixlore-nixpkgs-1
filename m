From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init at unstable-2025-04-26
Date: Tue, 27 May 2025 15:21:20 +0000
Message-ID: <402112.rc2109498376@nixpkgs.nixlore.dev>
In-Reply-To: <402112.patch.6a0b8a54a725@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev> <402112.patch.6a0b8a54a725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112#discussion_r2109498376
X-GitHub-Login: DieracDelta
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

Out of curiosity, is there a reason to use this commit in particular instead of one of the tagged releases?
