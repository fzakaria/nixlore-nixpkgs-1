From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spicetify-cli: 2.39.3 -> 2.39.5
Date: Sun, 16 Mar 2025 12:44:58 +0000
Message-ID: <386614.rc1997581696@nixpkgs.nixlore.dev>
In-Reply-To: <386614.patch.915668e6e064@nixpkgs.nixlore.dev>
References: <386614@nixpkgs.nixlore.dev> <386614.patch.915668e6e064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386614#discussion_r1997581696
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spicetify-cli/package.nix b/pkgs/by-name/sp/spicetify-cli/package.nix
> @@ -8,13 +8,13 @@
> [...]
>      owner = "spicetify";
>      repo = "cli";
>      rev = "v${version}";
> -    hash = "sha256-w4wrXgrsUNO3dUfzgx1Xua2heyrfxLFXB1hGwOcNAEs=";
> +    hash = "sha256-vqif3oLDm9SUrkY+qEYHUEmHN+psoK6GNUB+kA6sQ4Q=";
>    };
>  
>    vendorHash = "sha256-3U/qV81UXS/Xh3K6OnMUyRKeMSBQUHLP64EOQl6TfMY=";

vendor hash not updated, is that expected?
