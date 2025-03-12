From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: init at 0.10.9-unstable-2025-03-11
Date: Wed, 12 Mar 2025 22:47:47 +0000
Message-ID: <389363.rc1992396723@nixpkgs.nixlore.dev>
In-Reply-To: <389363.patch.b457b3934067@nixpkgs.nixlore.dev>
References: <389363@nixpkgs.nixlore.dev> <389363.patch.b457b3934067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389363#discussion_r1992396723
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logseq/package.nix b/pkgs/by-name/lo/logseq/package.nix
> @@ -0,0 +1,282 @@
> [...]
> +  ];
> +
> +  # we'll run the hook manually
> +  dontYarnInstallDeps = true;
> +
> +  env.PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "1";
> +  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
> +  env.MAVEN_REPO = "file://${mavenDeps}/.m2/repository";

Note to self: remove
