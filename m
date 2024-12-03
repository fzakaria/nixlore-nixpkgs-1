From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stardrop: init at 1.2.1
Date: Tue, 03 Dec 2024 13:43:14 +0000
Message-ID: <350713.rc1867745044@nixpkgs.nixlore.dev>
In-Reply-To: <350713.patch.a0310cbae382@nixpkgs.nixlore.dev>
References: <350713@nixpkgs.nixlore.dev> <350713.patch.a0310cbae382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350713#discussion_r1867745044
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stardrop/package.nix b/pkgs/by-name/st/stardrop/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +    patches = [ ./csproj-build.patch ];
> +
> +    projectFile = "Stardrop/Stardrop.csproj";
> +    executables = [ "Stardrop" ];
> +
> +    dotnet-sdk = dotnetCorePackages.sdk_7_0;
> +    dotnet-runtime = dotnetCorePackages.runtime_7_0;

.NET SDK 7 will be removed: #326335

Please try version 8.
