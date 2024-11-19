From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opentelemetry-collector-releases: init at 0.114.0
Date: Tue, 19 Nov 2024 23:50:36 +0000
Message-ID: <357386.rc1849311275@nixpkgs.nixlore.dev>
In-Reply-To: <357386.rc1849117921@nixpkgs.nixlore.dev>
References: <357386@nixpkgs.nixlore.dev> <357386.rc1849117921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357386#discussion_r1849311275
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/opentelemetry-collector/releases.nix b/pkgs/tools/misc/opentelemetry-collector/releases.nix
> @@ -0,0 +1,172 @@
> [...]
> +        go
> +      ];
> +
> +      inherit src;
> +
> +      outputHash = hash;
> +      outputHashMode = "recursive";
> +      outputHashAlgo = if hash == "" then "sha256" else null;

Ah, ok then. Sorry für the noise.
