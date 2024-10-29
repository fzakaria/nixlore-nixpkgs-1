From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] artifacts-credprovider: init at 1.3.0
Date: Tue, 29 Oct 2024 04:41:18 +0000
Message-ID: <352009.rc1820078284@nixpkgs.nixlore.dev>
In-Reply-To: <352009.patch.89ab1316931f@nixpkgs.nixlore.dev>
References: <352009@nixpkgs.nixlore.dev> <352009.patch.89ab1316931f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352009#discussion_r1820078284
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/artifacts-credprovider/package.nix b/pkgs/by-name/ar/artifacts-credprovider/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    license = lib.licenses.mit;
> +    longDescription = ''
> +      The Azure Artifacts Credential Provider automates the acquisition of credentials needed to restore NuGet packages as part of your .NET development workflow.
> +      It integrates with MSBuild, dotnet, and NuGet(.exe) and works on Windows, Mac, and Linux.
> +      Any time you want to use packages from an Azure Artifacts feed, the Credential Provider will automatically acquire and securely store a token on behalf of the NuGet client you're using
> +    '';
> +    maintainers = with lib.maintainers; [ khaneliman ];
> +    platforms = lib.platforms.all;

I suppose its prebuilt library isn't cross platform, and it contains `binaryNativeCode`?
