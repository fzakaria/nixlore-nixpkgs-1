From: "WillemToorenburgh" <WillemToorenburgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] melonloader-installer: init at 4.3.0
Date: Mon, 24 Feb 2025 22:48:25 +0000
Message-ID: <384656.rc1968528428@nixpkgs.nixlore.dev>
In-Reply-To: <384656.rc1968497063@nixpkgs.nixlore.dev>
References: <384656@nixpkgs.nixlore.dev> <384656.rc1968497063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384656#discussion_r1968528428
X-GitHub-Login: WillemToorenburgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/melonloader-installer/package.nix b/pkgs/by-name/me/melonloader-installer/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  projectFile = "MelonLoader.Installer/MelonLoader.Installer.csproj";
> +  dotnet-sdk = dotnetCorePackages.sdk_8_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_8_0;
> +  nugetDeps = ./deps.json;
> +  selfContainedBuild = true;
> +
> +  passthru.updateScript = gitUpdater { };

Found one! Committing shortly
