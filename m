From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crabfit: init at unstable-2023-08-02
Date: Sat, 13 Apr 2024 17:31:20 +0000
Message-ID: <300917.rc1564154663@nixpkgs.nixlore.dev>
In-Reply-To: <300917.rc1552057718@nixpkgs.nixlore.dev>
References: <300917@nixpkgs.nixlore.dev> <300917.rc1552057718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300917#discussion_r1564154663
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crabfit-frontend/package.nix b/pkgs/by-name/cr/crabfit-frontend/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  fetchFromGitHub,
> +  fetchYarnDeps,
> +  nodejs,
> +  yarn,
> +  fixup_yarn_lock,
> +  google-fonts,
> +  api_url ? "http://127.0.0.1:3000",
> +  frontend_url ? "crab.fit",

@Tom-Hubrecht would you mind opening a issue upstream?
