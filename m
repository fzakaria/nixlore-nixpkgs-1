From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cherry-studio: init at 1.0.1
Date: Thu, 20 Feb 2025 16:10:50 +0000
Message-ID: <382728.rc1963882114@nixpkgs.nixlore.dev>
In-Reply-To: <382728.patch.bceedda59e65@nixpkgs.nixlore.dev>
References: <382728@nixpkgs.nixlore.dev> <382728.patch.bceedda59e65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382728#discussion_r1963882114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/cherry-studio/package.nix b/pkgs/by-name/ch/cherry-studio/package.nix
> @@ -0,0 +1,152 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "CherryHQ";
> +    repo = "cherry-studio";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-4UpPTbK1rwzj7qRPYo9m4bfb3silZvAv/lNUfWTNEKs=";
> +  };
> +
> +  yarnOfflineCache = stdenvNoCC.mkDerivation {

Please use the new yarn tooling
