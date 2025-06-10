From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] socalabs-papu: init at 1.2.0
Date: Tue, 10 Jun 2025 18:20:48 +0000
Message-ID: <376524.rc2138526383@nixpkgs.nixlore.dev>
In-Reply-To: <376524.rc2012959248@nixpkgs.nixlore.dev>
References: <376524@nixpkgs.nixlore.dev> <376524.rc2012959248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376524#discussion_r2138526383
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/socalabs-papu/package.nix b/pkgs/by-name/so/socalabs-papu/package.nix
> @@ -0,0 +1,171 @@
> [...]
> +
> +  cmakeBuildType = "Release";
> +
> +  strictDeps = true;
> +
> +  preBuild = ''
> +    # build takes 10 years without this set
> +    HOME=(mktemp -d)

`writableTmpDirAsHomeHook`
