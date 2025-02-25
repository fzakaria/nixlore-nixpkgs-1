From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radarr: build from source
Date: Tue, 25 Feb 2025 15:22:00 +0000
Message-ID: <384974.rc1970004121@nixpkgs.nixlore.dev>
In-Reply-To: <384974.patch.01b810021c75@nixpkgs.nixlore.dev>
References: <384974@nixpkgs.nixlore.dev> <384974.patch.01b810021c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384974#discussion_r1970004121
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radarr/package.nix b/pkgs/by-name/ra/radarr/package.nix
> @@ -0,0 +1,205 @@
> [...]
> +    "src/NzbDrone.Test.Common/Radarr.Test.Common.csproj"
> +  ];
> +
> +  dotnetFlags = [
> +    "--property:TargetFramework=net8.0"
> +    "--property:EnableAnalyzers=false"
> +    # Override defaults in src/Directory.Build.props that use current time.
> +    "--property:Copyright=Copyright 2014-2025 radarr.tv (GNU General Public v3)"

```suggestion
    "--property:Copyright=Copyright 2014-2025 radarr.video (GNU General Public v3)"
```
