From: "ivalery111" <ivalery111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sobjectizer: init at 5.8.4
Date: Mon, 05 May 2025 05:49:29 +0000
Message-ID: <403862.rc2072871288@nixpkgs.nixlore.dev>
In-Reply-To: <403862.rc2072627309@nixpkgs.nixlore.dev>
References: <403862@nixpkgs.nixlore.dev> <403862.rc2072627309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403862#discussion_r2072871288
X-GitHub-Login: ivalery111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sobjectizer/package.nix b/pkgs/by-name/so/sobjectizer/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  callPackage,
> +  # attention:
> +  #   static and shared are both required for tests building(buildTests)
> +  withStatic ? true,
> +  withShared ? true,
> +  buildExamples ? false,
> +  buildTests ? true,
> +  buildAll ? false,

Please see the comment - https://github.com/NixOS/nixpkgs/pull/403862/files#r2072870963
