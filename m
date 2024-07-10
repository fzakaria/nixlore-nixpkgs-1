From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: 8.0.6 -> 8.0.7
Date: Wed, 10 Jul 2024 13:36:27 +0000
Message-ID: <326100.rc1672284266@nixpkgs.nixlore.dev>
In-Reply-To: <326100.patch.21e09041ab48@nixpkgs.nixlore.dev>
References: <326100@nixpkgs.nixlore.dev> <326100.patch.21e09041ab48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326100#discussion_r1672284266
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fsautocomplete/default.nix b/pkgs/development/tools/fsautocomplete/default.nix
> @@ -20,8 +27,8 @@ buildDotnetModule rec {
>        --replace TargetFrameworks TargetFramework \
>    '';
>  
> -  dotnet-sdk = with dotnetCorePackages; combinePackages [ sdk_6_0 sdk_7_0 sdk_8_0_2xx ];
> -  dotnet-runtime = dotnetCorePackages.sdk_8_0_2xx;
> +  dotnet-sdk = with dotnetCorePackages; combinePackages [ sdk_6_0 sdk_7_0 sdk_8_0_3xx ];

Would this work with 8_0_1xx?  at least that's guaranteed to be maintained.
