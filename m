From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sonarr: upgrade to dotnet 8 and 4.0.11.2680 -> 4.0.12.2823
Date: Fri, 07 Feb 2025 19:41:21 +0000
Message-ID: <380045.rc1947093532@nixpkgs.nixlore.dev>
In-Reply-To: <380045.patch.e16a609fa71d@nixpkgs.nixlore.dev>
References: <380045@nixpkgs.nixlore.dev> <380045.patch.e16a609fa71d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380045#discussion_r1947093532
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonarr/package.nix b/pkgs/by-name/so/sonarr/package.nix
> @@ -96,7 +117,7 @@ buildDotnetModule {
>    ];
>  
>    dotnetFlags = [
> -    "--property:TargetFramework=net6.0"
> +    "--property:TargetFramework=net8.0"
>      "--property:EnableAnalyzers=false"
>      # Override defaults in src/Directory.Build.props that use current time.
>      "--property:Copyright=Copyright 2014-2024 sonarr.tv (GNU General Public v3)"

```suggestion
    "--property:Copyright=Copyright 2014-2025 sonarr.tv (GNU General Public v3)"
```

Can you please update the year to 2025?

This is something that realistically has to be done once per year so not worth the effort of automating via updateScript 😅
