From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claudia: init at unstable-2025-07-02
Date: Wed, 02 Jul 2025 21:05:19 +0000
Message-ID: <421898.rc2180970357@nixpkgs.nixlore.dev>
In-Reply-To: <421898.patch.3b837021ecf4@nixpkgs.nixlore.dev>
References: <421898@nixpkgs.nixlore.dev> <421898.patch.3b837021ecf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421898#discussion_r2180970357
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claudia/package.nix b/pkgs/by-name/cl/claudia/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    nativeBuildInputs = [
> +      bun
> +      nodejs
> +    ];
> +
> +    outputHashMode = "recursive";
> +    outputHashAlgo = "sha256";
> +    outputHash = "sha256-ciY5hWt2H8eVvlvbERuTTKodXsB4LoTkzZpl0I7dmsc=";

Okay, thanks
