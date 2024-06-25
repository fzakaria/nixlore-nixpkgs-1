From: "arathunku" <arathunku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terramate: 0.8.4 -> 0.9.0
Date: Tue, 25 Jun 2024 09:24:47 +0000
Message-ID: <322347.rc1652344758@nixpkgs.nixlore.dev>
In-Reply-To: <322347.patch.6b8f92c020ae@nixpkgs.nixlore.dev>
References: <322347@nixpkgs.nixlore.dev> <322347.patch.6b8f92c020ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322347#discussion_r1652344758
X-GitHub-Login: arathunku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/terramate/default.nix b/pkgs/development/tools/misc/terramate/default.nix
> @@ -6,24 +6,24 @@
> [...]
>    # required for version info
>    nativeBuildInputs = [ git ];
>  
>    ldflags = [ "-extldflags" "-static" ];
>  
>    # Disable failing E2E tests preventing the package from building
> -  excludedPackages = [ "./cmd/terramate/e2etests/cloud" "./cmd/terramate/e2etests/core" ];
> +  excludedPackages = [ "./e2etests/cloud" "./e2etests/core" ];

Moved in: https://github.com/terramate-io/terramate/commit/2349f49c998dcf8b1270223a8c44bbaabdff0d23
