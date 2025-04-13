From: "Kritnich" <Kritnich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ism7mqtt: init at 0.0.17
Date: Sun, 13 Apr 2025 21:56:49 +0000
Message-ID: <398331.rc2041221296@nixpkgs.nixlore.dev>
In-Reply-To: <398331.rc2041174609@nixpkgs.nixlore.dev>
References: <398331@nixpkgs.nixlore.dev> <398331.rc2041174609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398331#discussion_r2041221296
X-GitHub-Login: Kritnich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/ism7mqtt/package.nix b/pkgs/by-name/is/ism7mqtt/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  nugetDeps = ./deps.json;
> +
> +  dotnet-sdk = dotnetCorePackages.sdk_8_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_8_0;
> +
> +  enableParallelBuilding = false;

Is parallel building disabled by default? When testing the build, it would fail without this option set.
