From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] socalabs-papu: init at 1.2.0
Date: Tue, 25 Mar 2025 21:22:35 +0000
Message-ID: <376524.rc2012959248@nixpkgs.nixlore.dev>
In-Reply-To: <376524.patch.1cd83581ef8d@nixpkgs.nixlore.dev>
References: <376524@nixpkgs.nixlore.dev> <376524.patch.1cd83581ef8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376524#discussion_r2012959248
X-GitHub-Login: ethancedwards8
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

Use writable tmp dir as home hook here
