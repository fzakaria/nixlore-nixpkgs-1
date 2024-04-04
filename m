From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crabfit: init at unstable-2023-08-02
Date: Thu, 04 Apr 2024 17:02:27 +0000
Message-ID: <300917.rc1552093453@nixpkgs.nixlore.dev>
In-Reply-To: <300917.rc1552057718@nixpkgs.nixlore.dev>
References: <300917@nixpkgs.nixlore.dev> <300917.rc1552057718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300917#discussion_r1552093453
X-GitHub-Login: RaitoBezarius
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

It would require overhauling the i18n system, I think this is out of scope for a first version, but we should have an issue documenting what we need here and make use of runtime variables for the i18n system.
